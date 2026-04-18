`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module: camera_capture
//
// Captures YUV422 stream from OV7670, writes 8-bit Y (luma) values to a
// 320x240 grayscale frame buffer with 2x2 downsampling.
//
// YUV422 data stream: Y0 U Y1 V  Y2 U Y3 V  ...
//   Every OTHER byte is Y (luma). U and V are chroma, discarded here.
//
// Architecture matches swarupm3/FPGA-Camera-Project reference cam_capture.sv:
//   - 4-state FSM: idle -> write -> end_row -> end_frame
//   - config_done gates entry to s_write
//   - s_end_frame resets coords every vsync -> continuous refresh
//   - Raw Y byte stored, no packing, no RGB math
//////////////////////////////////////////////////////////////////////////////////
module camera_capture (
    input  logic        pclk,
    input  logic        vsync,
    input  logic        href,
    input  logic [7:0]  data,
    input  logic        config_done,

    output logic [16:0] addr,
    output logic [7:0]  dout,
    output logic        we
);

    typedef enum logic [1:0] {
        S_IDLE,
        S_WRITE,
        S_END_ROW,
        S_END_FRAME
    } state_t;

    state_t state, next_state;

    logic [9:0]  pixel_x;      // Pixel column 0..639 in source frame
    logic [8:0]  pixel_y;      // Pixel row    0..479 in source frame
    logic        byte_toggle;  // 0 = Y byte incoming, 1 = U/V byte (discard)

    // ---------------------------------------------------------
    //  Next-state logic
    // ---------------------------------------------------------
    always_comb begin
        next_state = state;
        case (state)
            S_IDLE: begin
                if (vsync)                      next_state = S_END_FRAME;
                else if (config_done && href)   next_state = S_WRITE;
            end
            S_WRITE: begin
                if (vsync)                      next_state = S_END_FRAME;
                else if (!href)                 next_state = S_END_ROW;
            end
            S_END_ROW: begin
                if (href)                       next_state = S_WRITE;
                else                            next_state = S_IDLE;
            end
            S_END_FRAME: begin
                if (vsync)                      next_state = S_IDLE;
                else                            next_state = S_WRITE;
            end
            default: next_state = S_IDLE;
        endcase
    end

    // ---------------------------------------------------------
    //  State register + datapath
    // ---------------------------------------------------------
    always_ff @(posedge pclk) begin
        state <= next_state;
        we    <= 1'b0;  // default

        case (next_state)

            S_IDLE: begin
                byte_toggle <= 1'b0;
            end

            S_WRITE: begin
                if (!byte_toggle) begin
                    // This is a Y (luma) byte -- store it if on even pixel AND even row
                    // 2x2 downsample: writes a 320x240 image from 640x480 source
                    if (pixel_x[0] == 1'b0 && pixel_y[0] == 1'b0) begin
                        dout <= data;
                        // addr = (pixel_y/2) * 320 + (pixel_x/2)
                        addr <= pixel_y[8:1] * 17'd320 + {8'd0, pixel_x[9:1]};
                        we   <= 1'b1;
                    end
                    pixel_x     <= pixel_x + 10'd1;
                    byte_toggle <= 1'b1;
                end
                else begin
                    // This is a U or V byte -- discard, but still advance pixel_x
                    pixel_x     <= pixel_x + 10'd1;
                    byte_toggle <= 1'b0;
                end
            end

            S_END_ROW: begin
                pixel_x     <= '0;
                pixel_y     <= pixel_y + 9'd1;
                byte_toggle <= 1'b0;
            end

            S_END_FRAME: begin
                pixel_x     <= '0;
                pixel_y     <= '0;
                byte_toggle <= 1'b0;
            end

            default: ;
        endcase
    end
endmodule
