`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: ECE-Illinois
// Engineer: Zuofu Cheng
//
// Create Date: 06/08/2023 12:21:05 PM
// Design Name:
// Module Name: hdmi_text_controller_v1_0_AXI
// Project Name: ECE 385 - hdmi_text_controller
// Target Devices:
// Tool Versions:
// Description:
// This is a modified version of the Vivado template for an AXI4-Lite peripheral,
// rewritten into SystemVerilog for use with ECE 385.
//
// Camera support added Spring 2026
// Modified for YUV grayscale mode (2026)
//
// Dependencies:
//
// Revision:
// Revision 0.02 - File modified to be more consistent with generated template
// Revision 11/18 - Made comments less confusing
// Additional Comments:
//
//////////////////////////////////////////////////////////////////////////////////
`timescale 1 ns / 1 ps
module hdmi_text_controller_v1_0_AXI #
(
    parameter integer C_S_AXI_DATA_WIDTH = 32,
    parameter integer C_S_AXI_ADDR_WIDTH = 16
)
(
    // Users to add ports here
    input  logic [9:0] drawX,
    input  logic [9:0] drawY,
    input  logic       vsync,
    input  logic       vde,
    // Camera pixel data (8-bit grayscale from YUV Y channel)
    input  logic [7:0] cam_pixel,
    input  logic       cam_cfg_done,
    output logic [3:0] red,
    output logic [3:0] green,
    output logic [3:0] blue,
    // User ports ends
    input logic  S_AXI_ACLK,
    input logic  S_AXI_ARESETN,
    input logic [C_S_AXI_ADDR_WIDTH-1 : 0] S_AXI_AWADDR,
    input logic [2 : 0] S_AXI_AWPROT,
    input logic  S_AXI_AWVALID,
    output logic  S_AXI_AWREADY,
    input logic [C_S_AXI_DATA_WIDTH-1 : 0] S_AXI_WDATA,
    input logic [(C_S_AXI_DATA_WIDTH/8)-1 : 0] S_AXI_WSTRB,
    input logic  S_AXI_WVALID,
    output logic  S_AXI_WREADY,
    output logic [1 : 0] S_AXI_BRESP,
    output logic  S_AXI_BVALID,
    input logic  S_AXI_BREADY,
    input logic [C_S_AXI_ADDR_WIDTH-1 : 0] S_AXI_ARADDR,
    input logic [2 : 0] S_AXI_ARPROT,
    input logic  S_AXI_ARVALID,
    output logic  S_AXI_ARREADY,
    output logic [C_S_AXI_DATA_WIDTH-1 : 0] S_AXI_RDATA,
    output logic [1 : 0] S_AXI_RRESP,
    output logic  S_AXI_RVALID,
    input logic  S_AXI_RREADY
);
// AXI4LITE signals
logic [C_S_AXI_ADDR_WIDTH-1 : 0] axi_awaddr;
logic axi_awready;
logic axi_wready;
logic [1 : 0] axi_bresp;
logic axi_bvalid;
logic [C_S_AXI_ADDR_WIDTH-1 : 0] axi_araddr;
logic axi_arready;
logic [C_S_AXI_DATA_WIDTH-1 : 0] axi_rdata;
logic [1 : 0] axi_rresp;
logic axi_rvalid;
logic vsync_prev;
localparam integer ADDR_LSB = (C_S_AXI_DATA_WIDTH/32) + 1;
localparam integer OPT_MEM_ADDR_BITS = 13;
// bram logic:
logic [10:0]  reg_idx;
logic [31:0] palette_regs [0:7];
logic [31:0] bram_rdata_a;
logic [31:0] bram_rdata_b;
logic        bram_rvalid_delay;
logic [3:0]  bram_wea;
logic [C_S_AXI_ADDR_WIDTH-1:ADDR_LSB] bram_addra;
logic slv_reg_rden;
logic slv_reg_wren;
logic [C_S_AXI_DATA_WIDTH-1:0] reg_data_out;
integer byte_index;
logic aw_en;
// Separate read-only registers
logic [31:0] frame_counter;
// Display mode control register at AXI address offset 0x80B:
//   bit 0: cam_enable    - 1 = show camera, 0 = text only (default: 0 = text mode)
//   bit 1: text_overlay  - 1 = overlay text on camera, 0 = camera only
logic [31:0] display_mode_reg;
logic        cam_enable;
logic        text_overlay;
assign cam_enable   = display_mode_reg[0];
assign text_overlay = display_mode_reg[1];

assign S_AXI_AWREADY = axi_awready;
assign S_AXI_WREADY  = axi_wready;
assign S_AXI_BRESP   = axi_bresp;
assign S_AXI_BVALID  = axi_bvalid;
assign S_AXI_ARREADY = axi_arready;
assign S_AXI_RDATA   = axi_rdata;
assign S_AXI_RRESP   = axi_rresp;
assign S_AXI_RVALID  = axi_rvalid;

// Implement axi_awready generation
always_ff @(posedge S_AXI_ACLK)
begin
    if (S_AXI_ARESETN == 1'b0)
    begin
        axi_awready <= 1'b0;
        aw_en <= 1'b1;
    end
    else
    begin
        if (~axi_awready && S_AXI_AWVALID && S_AXI_WVALID && aw_en)
        begin
            axi_awready <= 1'b1;
            aw_en <= 1'b0;
        end
        else if (S_AXI_BREADY && axi_bvalid)
        begin
            aw_en <= 1'b1;
            axi_awready <= 1'b0;
        end
        else
        begin
            axi_awready <= 1'b0;
        end
    end
end

// Implement axi_awaddr latching
always_ff @(posedge S_AXI_ACLK)
begin
    if (S_AXI_ARESETN == 1'b0)
    begin
        axi_awaddr <= 0;
    end
    else
    begin
        if (~axi_awready && S_AXI_AWVALID && S_AXI_WVALID && aw_en)
        begin
            axi_awaddr <= S_AXI_AWADDR;
        end
    end
end

// Implement axi_wready generation
always_ff @(posedge S_AXI_ACLK)
begin
    if (S_AXI_ARESETN == 1'b0)
    begin
        axi_wready <= 1'b0;
    end
    else
    begin
        if (~axi_wready && S_AXI_WVALID && S_AXI_AWVALID && aw_en)
        begin
            axi_wready <= 1'b1;
        end
        else
        begin
            axi_wready <= 1'b0;
        end
    end
end

// Write enable signal
assign slv_reg_wren = axi_wready && S_AXI_WVALID && axi_awready && S_AXI_AWVALID;

// BRAM port A write enable logic
always_comb begin
    if (slv_reg_wren && (axi_awaddr[13] == 1'b0) &&
        (axi_awaddr[C_S_AXI_ADDR_WIDTH-1:ADDR_LSB] <= 1199))
        bram_wea = S_AXI_WSTRB;
    else
        bram_wea = 4'b0;
end

// BRAM port A address mux
always_comb begin
    if (slv_reg_wren && (axi_awaddr[13] == 1'b0))
        bram_addra = axi_awaddr[C_S_AXI_ADDR_WIDTH-1:ADDR_LSB];
    else
        bram_addra = axi_araddr[C_S_AXI_ADDR_WIDTH-1:ADDR_LSB];
end

// Palette registers + display mode register write logic
always_ff @(posedge S_AXI_ACLK) begin
    if (S_AXI_ARESETN == 1'b0) begin
        for (int i = 0; i < 8; i++)
            palette_regs[i] <= 32'b0;
        display_mode_reg <= 32'h0000_0000;
    end
    else if (slv_reg_wren) begin
        if (axi_awaddr[13] == 1'b1) begin
            if (axi_awaddr[C_S_AXI_ADDR_WIDTH-1:ADDR_LSB] >= 12'h800 &&
                axi_awaddr[C_S_AXI_ADDR_WIDTH-1:ADDR_LSB] <= 12'h807) begin
                for (byte_index = 0; byte_index <= 3; byte_index++) begin
                    if (S_AXI_WSTRB[byte_index])
                        palette_regs[axi_awaddr[C_S_AXI_ADDR_WIDTH-1:ADDR_LSB] - 12'h800]
                            [(byte_index*8) +: 8]
                            <= S_AXI_WDATA[(byte_index*8) +: 8];
                end
            end
            if (axi_awaddr[C_S_AXI_ADDR_WIDTH-1:ADDR_LSB] == 12'h80B) begin
                for (byte_index = 0; byte_index <= 3; byte_index++) begin
                    if (S_AXI_WSTRB[byte_index])
                        display_mode_reg[(byte_index*8) +: 8]
                            <= S_AXI_WDATA[(byte_index*8) +: 8];
                end
            end
        end
    end
end

// BRAM instantiation (text-mode VRAM)
blk_mem_gen_0 vram (
    .clka  (S_AXI_ACLK),
    .ena   (1'b1),
    .wea   (bram_wea),
    .addra (bram_addra),
    .dina  (S_AXI_WDATA),
    .douta (bram_rdata_a),
    .clkb  (S_AXI_ACLK),
    .enb   (1'b1),
    .web   (4'b0),
    .addrb (reg_idx),
    .dinb  (32'b0),
    .doutb (bram_rdata_b)
);

// Write response logic
always_ff @(posedge S_AXI_ACLK)
begin
    if (S_AXI_ARESETN == 1'b0)
    begin
        axi_bvalid <= 0;
        axi_bresp  <= 2'b0;
    end
    else
    begin
        if (axi_awready && S_AXI_AWVALID && ~axi_bvalid && axi_wready && S_AXI_WVALID)
        begin
            axi_bvalid <= 1'b1;
            axi_bresp  <= 2'b0;
        end
        else
        begin
            if (S_AXI_BREADY && axi_bvalid)
            begin
                axi_bvalid <= 1'b0;
            end
        end
    end
end

// Read address handling
always_ff @(posedge S_AXI_ACLK)
begin
    if (S_AXI_ARESETN == 1'b0)
    begin
        axi_arready <= 1'b0;
        axi_araddr  <= 32'b0;
    end
    else
    begin
        if (~axi_arready && S_AXI_ARVALID)
        begin
            axi_arready <= 1'b1;
            axi_araddr  <= S_AXI_ARADDR;
        end
        else
        begin
            axi_arready <= 1'b0;
        end
    end
end

always_ff @(posedge S_AXI_ACLK) begin
    if (S_AXI_ARESETN == 1'b0)
        bram_rvalid_delay <= 1'b0;
    else
        bram_rvalid_delay <= (axi_arready && S_AXI_ARVALID && ~axi_rvalid);
end

always_ff @(posedge S_AXI_ACLK) begin
    if (S_AXI_ARESETN == 1'b0) begin
        axi_rvalid <= 0;
        axi_rresp  <= 0;
    end else begin
        if (bram_rvalid_delay && ~axi_rvalid) begin
            axi_rvalid <= 1'b1;
            axi_rresp  <= 2'b0;
        end else if (axi_rvalid && S_AXI_RREADY) begin
            axi_rvalid <= 1'b0;
        end
    end
end

assign slv_reg_rden = axi_arready & S_AXI_ARVALID & ~axi_rvalid;

// Read mux
always_comb begin
    if (axi_araddr[13] == 1'b0) begin
        reg_data_out = bram_rdata_a;
    end
    else begin
        case (axi_araddr[C_S_AXI_ADDR_WIDTH-1:ADDR_LSB])
            12'h800: reg_data_out = palette_regs[0];
            12'h801: reg_data_out = palette_regs[1];
            12'h802: reg_data_out = palette_regs[2];
            12'h803: reg_data_out = palette_regs[3];
            12'h804: reg_data_out = palette_regs[4];
            12'h805: reg_data_out = palette_regs[5];
            12'h806: reg_data_out = palette_regs[6];
            12'h807: reg_data_out = palette_regs[7];
            12'h808: reg_data_out = frame_counter;
            12'h809: reg_data_out = {22'b0, drawX};
            12'h80A: reg_data_out = {22'b0, drawY};
            12'h80B: reg_data_out = display_mode_reg;
            12'h80C: reg_data_out = {31'b0, cam_cfg_done};
            default: reg_data_out = 32'b0;
        endcase
    end
end

always_ff @(posedge S_AXI_ACLK)
begin
    if (S_AXI_ARESETN == 1'b0)
    begin
        axi_rdata <= 0;
    end
    else
    begin
        if (bram_rvalid_delay)
        begin
            axi_rdata <= reg_data_out;
        end
    end
end

// Frame counter - increments on vsync falling edge
always_ff @(posedge S_AXI_ACLK)
begin
    if (S_AXI_ARESETN == 1'b0)
    begin
        frame_counter <= 32'b0;
        vsync_prev    <= 1'b0;
    end
    else
    begin
        vsync_prev <= vsync;
        if (vsync_prev == 1'b1 && vsync == 1'b0)
            frame_counter <= frame_counter + 1;
    end
end

// User logic - text rendering pipeline
logic [11:0] cols;
logic [6:0]  rows;
logic [11:0] curr;
logic [6:0]  target_char;
logic [10:0] addr;
logic [7:0]  font_data;
logic        pixel_bit;
logic        final_pixel;
logic        byte_sel;
logic [15:0] char_data;
logic [3:0]  fgd_idx;
logic [3:0]  bkg_idx;
logic [11:0] fgd_color;
logic [11:0] bkg_color;
logic        inv_bit_w2;

font_rom font_rom (
    .addr(addr),
    .data(font_data)
);

always_comb begin
    cols     = (drawX / 8);
    rows     = (drawY / 16);
    curr     = (rows * 80) + cols;
    reg_idx  = (curr / 2);
    byte_sel = curr[0];
end

always_comb begin
    case (byte_sel)
        1'b0: char_data = bram_rdata_b[15:0];
        1'b1: char_data = bram_rdata_b[31:16];
        default: char_data = 16'h0000;
    endcase
end

assign addr = {target_char[6:0], drawY[3:0]};
assign target_char = char_data[14:8];
assign inv_bit_w2  = char_data[15];
assign fgd_idx     = char_data[7:4];
assign bkg_idx     = char_data[3:0];

// Color palette lookup
always_comb begin
    if (fgd_idx[0] == 1'b0)
        fgd_color = {palette_regs[fgd_idx[3:1]][11:8],
                     palette_regs[fgd_idx[3:1]][7:4],
                     palette_regs[fgd_idx[3:1]][3:0]};
    else
        fgd_color = {palette_regs[fgd_idx[3:1]][27:24],
                     palette_regs[fgd_idx[3:1]][23:20],
                     palette_regs[fgd_idx[3:1]][19:16]};
    if (bkg_idx[0] == 1'b0)
        bkg_color = {palette_regs[bkg_idx[3:1]][11:8],
                     palette_regs[bkg_idx[3:1]][7:4],
                     palette_regs[bkg_idx[3:1]][3:0]};
    else
        bkg_color = {palette_regs[bkg_idx[3:1]][27:24],
                     palette_regs[bkg_idx[3:1]][23:20],
                     palette_regs[bkg_idx[3:1]][19:16]};
end

// Color output with camera/text mux
// Camera mode outputs 8-bit grayscale replicated into R/G/B (upper 4 bits)
always_comb begin
    pixel_bit   = font_data[7 - drawX[2:0]];
    final_pixel = pixel_bit ^ inv_bit_w2;

    if (~vde) begin
        // Blanking interval - always black
        red   = 4'b0;
        green = 4'b0;
        blue  = 4'b0;
    end
    else if (cam_enable) begin
        // Camera mode (grayscale)
        if (text_overlay && final_pixel == 1'b1) begin
            // Text overlay: show foreground text pixels on top of camera
            red   = fgd_color[11:8];
            green = fgd_color[7:4];
            blue  = fgd_color[3:0];
        end
        else begin
            // Grayscale: upper 4 bits of 8-bit luma, replicated to R/G/B
            red   = cam_pixel[7:4];
            green = cam_pixel[7:4];
            blue  = cam_pixel[7:4];
        end
    end
    else begin
        // Original text-only mode
        if (final_pixel == 1'b0) begin
            red   = bkg_color[11:8];
            green = bkg_color[7:4];
            blue  = bkg_color[3:0];
        end
        else begin
            red   = fgd_color[11:8];
            green = fgd_color[7:4];
            blue  = fgd_color[3:0];
        end
    end
end
endmodule
