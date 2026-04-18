`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module: camera_configure
//
// Top-level camera configuration module. Contains:
//   1. A ROM of {register_address, register_data} pairs for OV7670 (YUV422 mode)
//   2. An SCCB (I2C-like) master that writes each pair sequentially
//
// Active after reset is deasserted (i.e., after power-up delay).
// Directly drives cam_sioc and cam_siod pins.
//
// Configures OV7670 for:
//   - YUV422 output format (Y U Y V byte stream)
//   - Full VGA 640x480, no scaling
//   - Auto gain, auto exposure, auto white balance enabled
//////////////////////////////////////////////////////////////////////////////////
module camera_configure (
    input  logic clk,           // System clock (100 MHz)
    input  logic reset,         // Active-high reset
    output logic sioc,          // SCCB clock output
    inout  wire  siod,          // SCCB data (bidirectional)
    output logic done           // High when all registers written
);
    // ---------------------------------------------------------
    //  Configuration ROM - YUV422 mode
    // ---------------------------------------------------------
    // Each entry: { 8'h reg_addr, 8'h reg_data }
    // OV7670 I2C write address = 0x42
    //
    // Entry 16'hFF_F0 is a sentinel used to insert a delay; SCCB FSM skips
    // writing this value and goes straight to the delay state.
    //
    localparam NUM_REGS = 24;

    logic [15:0] rom [0:NUM_REGS-1];

    initial begin
        // ---- RESET ----
        rom[0]  = 16'h12_80;   // COM7: Soft reset all registers
        rom[1]  = 16'hFF_F0;   // Sentinel for long delay after reset

        // ---- BASIC MODE: YUV422, full VGA, no scaling ----
        rom[2]  = 16'h12_00;   // COM7: YUV output, no RGB
        rom[3]  = 16'h11_00;   // CLKRC: no prescaling (use full XCLK)
        rom[4]  = 16'h0C_00;   // COM3: no scaling, no DCW
        rom[5]  = 16'h3E_00;   // COM14: no PCLK scaling
        rom[6]  = 16'h04_00;   // COM1: disable CCIR656

        // ---- OUTPUT FORMAT ----
        rom[7]  = 16'h40_00;   // COM15: full output range, no RGB limits
        rom[8]  = 16'h3A_04;   // TSLB: YUYV byte order (critical for correct Y extraction)

        // ---- AUTO GAIN / EXPOSURE / WHITE BALANCE ----
        rom[9]  = 16'h13_E5;   // COM8: AGC, AEC, AWB enabled
        rom[10] = 16'h14_18;   // COM9: 4x AGC ceiling
        rom[11] = 16'hA5_05;   // BD50MAX
        rom[12] = 16'hAB_07;   // BD60MAX
        rom[13] = 16'h24_95;   // AGC upper limit
        rom[14] = 16'h25_33;   // AGC lower limit
        rom[15] = 16'h26_E3;   // AGC/AEC fast mode region

        // ---- VGA WINDOWING ----
        rom[16] = 16'h17_13;   // HSTART
        rom[17] = 16'h18_01;   // HSTOP
        rom[18] = 16'h32_6B;   // HREF
        rom[19] = 16'h19_02;   // VSTART
        rom[20] = 16'h1A_7A;   // VSTOP
        rom[21] = 16'h03_0A;   // VREF

        // ---- MISC ----
        rom[22] = 16'h1E_00;   // MVFP: no mirror/flip (try 0x10/0x20/0x30 if image inverted)
        rom[23] = 16'h69_00;   // GFIX: gain fix
    end

    // ---------------------------------------------------------
    //  SCCB Write State Machine
    // ---------------------------------------------------------
    // OV7670 SCCB write address: 0x42
    localparam [7:0] DEVICE_ADDR = 8'h42;

    // SCCB clock speed: ~20 kHz (conservative, safe for marginal pull-ups)
    // At 100 MHz system clock: half-period = 2500 cycles
    localparam SCCB_HALF_PERIOD = 2500;

    typedef enum logic [3:0] {
        S_IDLE,
        S_START,
        S_SEND_BIT,
        S_SEND_BIT_HIGH,
        S_ACK_LOW,
        S_ACK_HIGH,
        S_ACK_CHECK,
        S_STOP_LOW,
        S_STOP_MID,
        S_STOP_HIGH,
        S_DELAY,
        S_DONE
    } state_t;

    state_t state;

    logic [11:0] clk_cnt;           // Counter for SCCB timing (widened for safety)
    logic [6:0]  rom_idx;           // Current register index
    logic [23:0] shift_reg;         // {device_addr, reg_addr, reg_data}
    logic [4:0]  bit_cnt;           // Bit counter
    logic [1:0]  byte_cnt;          // Which byte
    logic [19:0] delay_cnt;         // Delay counter between writes
    logic        siod_out;          // SDA output value
    logic        siod_oe;           // SDA output enable (1 = drive, 0 = high-Z)

    assign siod = siod_oe ? siod_out : 1'bz;

    always_ff @(posedge clk) begin
        if (reset) begin
            state     <= S_IDLE;
            sioc      <= 1'b1;
            siod_out  <= 1'b1;
            siod_oe   <= 1'b1;
            rom_idx   <= '0;
            done      <= 1'b0;
            clk_cnt   <= '0;
            bit_cnt   <= '0;
            delay_cnt <= '0;
        end else begin
            case (state)
                // ---- Wait for next register or skip sentinel ----
                S_IDLE: begin
                    sioc     <= 1'b1;
                    siod_out <= 1'b1;
                    siod_oe  <= 1'b1;
                    if (rom_idx < NUM_REGS) begin
                        // Skip sentinel entry (delay marker) without sending on bus
                        if (rom[rom_idx] == 16'hFF_F0) begin
                            rom_idx   <= rom_idx + 1;
                            delay_cnt <= '0;
                            state     <= S_DELAY;
                        end else begin
                            shift_reg <= {DEVICE_ADDR, rom[rom_idx]};
                            bit_cnt   <= 5'd23;
                            byte_cnt  <= 2'd0;
                            clk_cnt   <= '0;
                            state     <= S_START;
                        end
                    end else begin
                        done  <= 1'b1;
                        state <= S_DONE;
                    end
                end

                // ---- START condition: SDA goes low while SCL is high ----
                S_START: begin
                    if (clk_cnt < SCCB_HALF_PERIOD) begin
                        clk_cnt  <= clk_cnt + 1;
                        siod_out <= 1'b0;   // SDA low (start)
                        sioc     <= 1'b1;   // SCL still high
                    end else begin
                        clk_cnt <= '0;
                        sioc    <= 1'b0;    // SCL goes low
                        state   <= S_SEND_BIT;
                    end
                end

                // ---- Send a data bit: set SDA while SCL is low ----
                S_SEND_BIT: begin
                    if (clk_cnt < SCCB_HALF_PERIOD) begin
                        clk_cnt  <= clk_cnt + 1;
                        siod_out <= shift_reg[23];  // MSB first
                        siod_oe  <= 1'b1;
                        sioc     <= 1'b0;
                    end else begin
                        clk_cnt <= '0;
                        state   <= S_SEND_BIT_HIGH;
                    end
                end

                // ---- Clock the bit: SCL goes high ----
                S_SEND_BIT_HIGH: begin
                    if (clk_cnt < SCCB_HALF_PERIOD) begin
                        clk_cnt <= clk_cnt + 1;
                        sioc    <= 1'b1;
                    end else begin
                        clk_cnt   <= '0;
                        shift_reg <= {shift_reg[22:0], 1'b0};
                        sioc      <= 1'b0;

                        if (bit_cnt[2:0] == 3'd0) begin
                            state <= S_ACK_LOW;
                        end else begin
                            bit_cnt <= bit_cnt - 1;
                            state   <= S_SEND_BIT;
                        end
                    end
                end

                // ---- ACK: release SDA, clock high ----
                S_ACK_LOW: begin
                    if (clk_cnt < SCCB_HALF_PERIOD) begin
                        clk_cnt <= clk_cnt + 1;
                        siod_oe <= 1'b0;    // Release SDA for ACK
                        sioc    <= 1'b0;
                    end else begin
                        clk_cnt <= '0;
                        state   <= S_ACK_HIGH;
                    end
                end

                S_ACK_HIGH: begin
                    if (clk_cnt < SCCB_HALF_PERIOD) begin
                        clk_cnt <= clk_cnt + 1;
                        sioc    <= 1'b1;
                    end else begin
                        clk_cnt <= '0;
                        sioc    <= 1'b0;
                        state   <= S_ACK_CHECK;
                    end
                end

                S_ACK_CHECK: begin
                    siod_oe <= 1'b1;
                    if (bit_cnt == 5'd0) begin
                        state <= S_STOP_LOW;
                    end else begin
                        bit_cnt <= bit_cnt - 1;
                        state   <= S_SEND_BIT;
                    end
                end

                // ---- STOP condition: SDA goes high while SCL is high ----
                S_STOP_LOW: begin
                    if (clk_cnt < SCCB_HALF_PERIOD) begin
                        clk_cnt  <= clk_cnt + 1;
                        siod_out <= 1'b0;
                        siod_oe  <= 1'b1;
                        sioc     <= 1'b0;
                    end else begin
                        clk_cnt <= '0;
                        state   <= S_STOP_MID;
                    end
                end

                S_STOP_MID: begin
                    if (clk_cnt < SCCB_HALF_PERIOD) begin
                        clk_cnt <= clk_cnt + 1;
                        sioc    <= 1'b1;
                    end else begin
                        clk_cnt <= '0;
                        state   <= S_STOP_HIGH;
                    end
                end

                S_STOP_HIGH: begin
                    if (clk_cnt < SCCB_HALF_PERIOD) begin
                        clk_cnt  <= clk_cnt + 1;
                        siod_out <= 1'b1;
                    end else begin
                        clk_cnt   <= '0;
                        rom_idx   <= rom_idx + 1;
                        delay_cnt <= '0;
                        state     <= S_DELAY;
                    end
                end

                // ---- Delay between writes ----
                S_DELAY: begin
                    // 10ms delay after soft reset (rom_idx==1 means we just wrote rom[0])
                    // 1ms delay otherwise
                    if (rom_idx == 1 || rom_idx == 2) begin
                        if (delay_cnt < 20'd1_000_000)  // 10ms @ 100 MHz
                            delay_cnt <= delay_cnt + 1;
                        else
                            state <= S_IDLE;
                    end else begin
                        if (delay_cnt < 20'd100_000)    // 1ms @ 100 MHz
                            delay_cnt <= delay_cnt + 1;
                        else
                            state <= S_IDLE;
                    end
                end

                S_DONE: begin
                    done     <= 1'b1;
                    sioc     <= 1'b1;
                    siod_out <= 1'b1;
                    siod_oe  <= 1'b1;
                end

                default: state <= S_IDLE;
            endcase
        end
    end
endmodule
