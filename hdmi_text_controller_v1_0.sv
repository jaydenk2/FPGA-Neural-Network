//Provided HDMI_Text_controller_v1_0 for HDMI AXI4 IP
//Fall 2024 Distribution
//Modified 3/10/24 by Zuofu
//Updated 11/18/24 by Zuofu
//Camera support added Spring 2026
//Modified for YUV grayscale mode (2026)
`timescale 1 ns / 1 ps
module hdmi_text_controller_v1_0 #
(
    parameter integer C_AXI_DATA_WIDTH = 32,
    parameter integer C_AXI_ADDR_WIDTH = 16
)
(
    output logic hdmi_clk_n,
    output logic hdmi_clk_p,
    output logic [2:0] hdmi_tx_n,
    output logic [2:0] hdmi_tx_p,
    // OV7670 Camera ports
    output logic        cam_sioc,
    inout  wire         cam_siod,
    input  logic        cam_vsync,
    input  logic        cam_href,
    input  logic        cam_pclk,
    output logic        cam_xclk,
    output logic        cam_reset_n,
    output logic        cam_pwdn,
    input  logic [7:0]  cam_data,
    // AXI
    input logic  axi_aclk,
    input logic  axi_aresetn,
    input logic [C_AXI_ADDR_WIDTH-1 : 0] axi_awaddr,
    input logic [2 : 0] axi_awprot,
    input logic  axi_awvalid,
    output logic  axi_awready,
    input logic [C_AXI_DATA_WIDTH-1 : 0] axi_wdata,
    input logic [(C_AXI_DATA_WIDTH/8)-1 : 0] axi_wstrb,
    input logic  axi_wvalid,
    output logic  axi_wready,
    output logic [1 : 0] axi_bresp,
    output logic  axi_bvalid,
    input logic  axi_bready,
    input logic [C_AXI_ADDR_WIDTH-1 : 0] axi_araddr,
    input logic [2 : 0] axi_arprot,
    input logic  axi_arvalid,
    output logic  axi_arready,
    output logic [C_AXI_DATA_WIDTH-1 : 0] axi_rdata,
    output logic [1 : 0] axi_rresp,
    output logic  axi_rvalid,
    input logic  axi_rready
);
// Internal signals
logic clk_25, clk_125, locked;
logic clk_24;                       // 24 MHz for camera
logic [9:0] drawX, drawY;
logic vsync, hsync, vde;
logic [3:0] red, green, blue;
logic reset;
assign reset = ~axi_aresetn | ~locked;

// Camera internal signals - NOW 8-BIT GRAYSCALE (YUV Y-byte)
logic [16:0] cam_wr_addr;
logic [7:0]  cam_wr_data;
logic        cam_wr_en;
logic [16:0] cam_rd_addr;
reg   [7:0]  cam_rd_data;
logic        cam_cfg_done;

// Instantiation of Axi Bus Interface AXI
hdmi_text_controller_v1_0_AXI # (
    .C_S_AXI_DATA_WIDTH(C_AXI_DATA_WIDTH),
    .C_S_AXI_ADDR_WIDTH(C_AXI_ADDR_WIDTH)
) hdmi_text_controller_v1_0_AXI_inst (
    .drawX(drawX),
    .drawY(drawY),
    .vsync(vsync),
    .vde(vde),
    .cam_pixel(cam_rd_data),        // 8-bit grayscale now
    .cam_cfg_done(cam_cfg_done),
    .red(red),
    .green(green),
    .blue(blue),
    .S_AXI_ACLK(axi_aclk),
    .S_AXI_ARESETN(axi_aresetn),
    .S_AXI_AWADDR(axi_awaddr),
    .S_AXI_AWPROT(axi_awprot),
    .S_AXI_AWVALID(axi_awvalid),
    .S_AXI_AWREADY(axi_awready),
    .S_AXI_WDATA(axi_wdata),
    .S_AXI_WSTRB(axi_wstrb),
    .S_AXI_WVALID(axi_wvalid),
    .S_AXI_WREADY(axi_wready),
    .S_AXI_BRESP(axi_bresp),
    .S_AXI_BVALID(axi_bvalid),
    .S_AXI_BREADY(axi_bready),
    .S_AXI_ARADDR(axi_araddr),
    .S_AXI_ARPROT(axi_arprot),
    .S_AXI_ARVALID(axi_arvalid),
    .S_AXI_ARREADY(axi_arready),
    .S_AXI_RDATA(axi_rdata),
    .S_AXI_RRESP(axi_rresp),
    .S_AXI_RVALID(axi_rvalid),
    .S_AXI_RREADY(axi_rready)
);

// Clocking Wizard
// NOTE: You must reconfigure clk_wiz_0 to add clk_out3 = 24 MHz
//       Double-click clk_wiz_0 -> Output Clocks -> enable clk_out3 -> 24 MHz
clk_wiz_0 clk_wiz_inst (
    .clk_out1(clk_25),
    .clk_out2(clk_125),
    .clk_out3(clk_24),             // 24 MHz for camera XCLK
    .locked(locked),
    .reset(~axi_aresetn),
    .clk_in1(axi_aclk)
);

// VGA Controller
vga_controller vga_inst (
    .pixel_clk(clk_25),
    .reset(reset),
    .hs(hsync),
    .vs(vsync),
    .active_nblank(vde),
    .drawX(drawX),
    .drawY(drawY),
    .sync()
);

// HDMI TX
hdmi_tx_0 hdmi_inst (
    .pix_clk(clk_25),
    .pix_clkx5(clk_125),
    .pix_clk_locked(locked),
    .rst(reset),
    .red(red),
    .green(green),
    .blue(blue),
    .hsync(hsync),
    .vsync(vsync),
    .vde(vde),
    .aux0_din(4'b0),
    .aux1_din(4'b0),
    .aux2_din(4'b0),
    .ade(1'b0),
    .TMDS_CLK_N(hdmi_clk_n),
    .TMDS_CLK_P(hdmi_clk_p),
    .TMDS_DATA_N(hdmi_tx_n),
    .TMDS_DATA_P(hdmi_tx_p)
);

// =================================================================
// Camera support
// =================================================================

// Drive camera master clock
assign cam_xclk = clk_24;

// Camera power-up sequencing
logic [23:0] pwrup_cnt;
logic        pwrup_done;
always_ff @(posedge axi_aclk) begin
    if (~axi_aresetn) begin
        pwrup_cnt  <= '0;
        pwrup_done <= 1'b0;
    end else if (!pwrup_done) begin
        pwrup_cnt <= pwrup_cnt + 1;
        if (pwrup_cnt == 24'hFF_FFFF)
            pwrup_done <= 1'b1;
    end
end
assign cam_reset_n = (pwrup_cnt > 24'h7F_FFFF);
assign cam_pwdn    = 1'b0;

// SCCB Controller - configure OV7670 registers (YUV422 mode)
camera_configure camera_cfg_inst (
    .clk    (axi_aclk),
    .reset  (!pwrup_done),
    .sioc   (cam_sioc),
    .siod   (cam_siod),
    .done   (cam_cfg_done)
);

// Camera Pixel Capture (runs in cam_pclk domain)
// Outputs 8-bit Y (luma) values, 320x240 downsampled
camera_capture capture_inst (
    .pclk        (cam_pclk),
    .vsync       (cam_vsync),
    .href        (cam_href),
    .data        (cam_data),
    .config_done (cam_cfg_done),
    .addr        (cam_wr_addr),
    .dout        (cam_wr_data),
    .we          (cam_wr_en)
);

// Camera Frame Buffer - 320x240 x 8-bit grayscale = 76800 bytes ~= 75 KB
// Comfortably fits in Spartan-7 BRAM
(* ram_style = "block" *) logic [7:0] cam_framebuf [0:76799];

// Port A - camera write (cam_pclk domain)
always_ff @(posedge cam_pclk) begin
    if (cam_wr_en)
        cam_framebuf[cam_wr_addr] <= cam_wr_data;
end

// Port B - display read (clk_25 domain)
always_ff @(posedge clk_25) begin
    cam_rd_data <= cam_framebuf[cam_rd_addr];
end

// Map 640x480 VGA coordinates to 320x240 buffer (2x scaling on display side)
assign cam_rd_addr = (drawY[9:1]) * 17'd320 + {7'd0, drawX[9:1]};

// =================================================================
// END camera
// =================================================================
endmodule
