// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Wed Apr  8 18:44:27 2026
// Host        : rgbboi running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/jayki/ECE385/ip_repo/hdmi_text_controller_1_0/src/blk_mem_gen_0/blk_mem_gen_0_sim_netlist.v
// Design      : blk_mem_gen_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7s50csga324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "blk_mem_gen_0,blk_mem_gen_v8_4_5,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_5,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module blk_mem_gen_0
   (clka,
    ena,
    wea,
    addra,
    dina,
    douta,
    clkb,
    enb,
    web,
    addrb,
    dinb,
    doutb);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [3:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [10:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [31:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [31:0]douta;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTB, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clkb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB EN" *) input enb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB WE" *) input [3:0]web;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB ADDR" *) input [10:0]addrb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DIN" *) input [31:0]dinb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DOUT" *) output [31:0]doutb;

  wire [10:0]addra;
  wire [10:0]addrb;
  wire clka;
  wire clkb;
  wire [31:0]dina;
  wire [31:0]dinb;
  wire [31:0]douta;
  wire [31:0]doutb;
  wire ena;
  wire enb;
  wire [3:0]wea;
  wire [3:0]web;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_rsta_busy_UNCONNECTED;
  wire NLW_U0_rstb_busy_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [10:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [10:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "11" *) 
  (* C_ADDRB_WIDTH = "11" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "8" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "0" *) 
  (* C_COUNT_36K_BRAM = "2" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "0" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "0" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     10.7492 mW" *) 
  (* C_FAMILY = "spartan7" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "1" *) 
  (* C_HAS_ENB = "1" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "0" *) 
  (* C_HAS_RSTB = "0" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "blk_mem_gen_0.mem" *) 
  (* C_INIT_FILE_NAME = "no_coe_file_loaded" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "0" *) 
  (* C_MEM_TYPE = "2" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "1200" *) 
  (* C_READ_DEPTH_B = "1200" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "32" *) 
  (* C_READ_WIDTH_B = "32" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "0" *) 
  (* C_USE_BYTE_WEA = "1" *) 
  (* C_USE_BYTE_WEB = "1" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "4" *) 
  (* C_WEB_WIDTH = "4" *) 
  (* C_WRITE_DEPTH_A = "1200" *) 
  (* C_WRITE_DEPTH_B = "1200" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "32" *) 
  (* C_WRITE_WIDTH_B = "32" *) 
  (* C_XDEVICEFAMILY = "spartan7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  blk_mem_gen_0_blk_mem_gen_v8_4_5 U0
       (.addra(addra),
        .addrb(addrb),
        .clka(clka),
        .clkb(clkb),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb(dinb),
        .douta(douta),
        .doutb(doutb),
        .eccpipece(1'b0),
        .ena(ena),
        .enb(enb),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[10:0]),
        .regcea(1'b0),
        .regceb(1'b0),
        .rsta(1'b0),
        .rsta_busy(NLW_U0_rsta_busy_UNCONNECTED),
        .rstb(1'b0),
        .rstb_busy(NLW_U0_rstb_busy_UNCONNECTED),
        .s_aclk(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[3:0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_dbiterr(NLW_U0_s_axi_dbiterr_UNCONNECTED),
        .s_axi_injectdbiterr(1'b0),
        .s_axi_injectsbiterr(1'b0),
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[10:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[31:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(wea),
        .web(web));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2022.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
VHPlDkoDlWlBfBMvPBmGYmaek3s9hXXhjF28kllYPnaNm3TSnzzpXHWHc8Ye9/2L2yiQfJ1hTWou
Ia/zeQ8h9/dtr6QB5YkyW4wlb/LbMgXb+DGIXPSllNl0IMsRQIcQDbcQm1bO/nlhb+2pjxiuaQrl
DbvxoDwPs7z3LunRxsg=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
lmIhoX8hXuc7tNV1sXY1K2/gXL7Y7Hq73qQF7+x03UWWTRd3uhGmVQtOMVbhIW+66UkWUHiD26zL
fzqGor8bgSNGpSFyS11k4TwLQT4OfAMGO8C9Qmmh4+VENBnpS9TW+wHzCv8oUwht7xYtYRZvOvYK
F3fMppz2sBkUd1lciw98ZE/UmNkhqBuMfIYF43j45DEJ55PBhOZNg91Ls4v3qBHyBAaYPFFoMry3
d5Fw1PZyFQSEOSSpwgyds2aN0g6oIwl7zm0LJrM9VDAOxBUE50hk+oHr4jj8J8UhHQJnlEHm1Idm
rvxKygNKRvfSpa90NYxZJFYgqnrMYg+19+9aZA==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
VkyCjO2onoeZWEoYQ/4ue7X5mkHyTYVW9xjdoTsGS4GdP/Q64VaCZL/jr6R8DVDXPMnH7tRMrDpo
jpYBnyzSgOkfgqM+96ioC2fDyAaG4gYgGLmrBR6qK3/mxXwAZZX+GJ9R/eWXkc9h8xN+gsSSX6/M
jIQCgeT6q7PB4dWT6KY=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Iub91V+TnhVlZCSLu6iKmFjix71y6/l83OPTs8uewWvkE7WcqYxEKi9fonXEkzAtWzuKwEUqnOlN
VBsNJqPUdKcd22q523mrdt89mpdosWD+hvZdO7ELhJniY5u9h49FFkubpN2JiUTcIcKEYxVNlds4
wyvaYUqbPVH5v2ooJwDdimS4GVn9HerCOgPwfshvQDNlMTxLcYju4v8BHMc5Rub9Q/ihvpQU74v2
ouZ9XIwA+C6pBLwvaqS8jE7HXOokgqJilaX/W/t+KEgiFry/txRTMU9WMD7tCN7lcfjCydmS3Lq+
3u6Hsr0S8BwNjcaDpZDnBTygUJd4JSqREnk33w==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
U46EWFmKmpZGaWfyL+dokyQtJtaOYsa7HCW/+fdtw9/yHKTWFpmqKBZngBj5rPkNhtTDDCJkqsYj
tUXg1j4tgIBaCQn9B0q/aG+B3gPLrudp9hLL25mVbsfiTzdekiV2hJMmhuMoavKKPJHC6zyW7kZi
80er82OQy8h+Df/fe6TRjH9xEt3/b80tRKUMbxkLfnnkAyyf1KfOhB6/uyI4mwXuQR+DsAbzybKR
YtXpOiW72tGrXTFlzcwbHamWZefqsilVpBw6V5dh33vYKGx50xwWpj76maAkpQrOpB7zufeldJe4
W1UOEN84AZdRTLkVSxamWo/wp8nP9fiGS/ItRw==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2021_07", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
qczgIJYpE/SzErzK7eWJBGcDFEzDLm8cKbwJbPXuM6YnJxx44W+E60R3war7K2QGFAkOoCDUtDC7
SghJGF32btaDLzeKm0tQ669sBtQmMIaBrlt7I9QBkNM8zN9GL92qxNC9o3UVWMOYy5BmH8nUPgcE
O6lRubeltlrTuDe7UJQ2nEPHcXjpUJJ8dxktyW+LovBy1OxW8g4GRAsmEJsoOEg0HuDdWcc4IshJ
PvwPJ7LblELAKsdkSt65y9VaklaEm7MlH4ImlgIa74TgRmutLUbWxM1QYhGE5rAzFhGU5i3RJOdx
L3N7GGGvLMW2z9NSHbIFX+/eNII9fNJ9nZbgLA==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Ti1NUgDv8YPk90APMwfu/mRr38QYwAxZfv0T6zQ89YS55t2EquEGVqrEafYX6rTydLOw8le1Oucv
f2oERpSSSTih/ScZneSZmuPE/Zh2BU1Ajv0j+/+0uEWXU+5lLPbDJjnapTmJXih1MYPf0SHpZZmE
BKj2IEBI9MPZlh6bxpa5BWJnyPdAvHf+UNaMXU9+pmbtrzUVebql4mFJu45Z3+ehmFY4FBW3zXMF
44C4TlHACLwL3vHVMCVfeKhgdVDbpE+/IFhTStz7mZ9h9RKGanQcs6YDVM1R+2RKA1QT1fX4FiQc
1V+FGmrm1ujxmFGXwpfNKByVlfCY0oWhRJCYYQ==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
HuEXFK0NXt09xU2yxxjng1OLsT+ZEM4EhqBgpr9D2ljw2vDaMBrqEsRQTc2B9soDq3ewDduHJXBd
OGYxkPnoN6LhjULtB2nTgjcH6NxA4puZ1ZNcndDndVBo8rTW5W1OqHq6InAG0CqPpTIkuqz3ECPl
EysI++MCDfH6tIzlekxJFIJ1McJsTq5rFuLzMMcrmkBxgcayDpOcCFuzZzCczxmt/cCCIKmDybwT
OQXmOcLJoYLP4sFu6R9c6xO8i6p++crv2N3eIxZHKbek9xBBZqQM9EYuEtsbkqAs9XZpa16i5njR
BDFxTKcP6r7JgFALJE89AZhBbate5JXWp0v4ECZD18aEL17CipwcWPutNMdG1apzSPP5y59n7rMG
yxBPz1gKHc3Emkl4WcO0hjICxqmO6dMXoY8JvBSf6ry2l0sH9Ihr3Bq5WWmlhPHnoaNr5jl//vNe
KfToWtn97eoVSt1LnmXXnSpdigbHr0UIg8AdkpdkuNRaWdVicDdgSo49

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
mokwst2bn6UxD6V9UdIgCIG1QQ/d0FiJqYGOTI2eHPV6YElaLjnJ8DnQmZnGS95o3x93FDOoa58C
RwYsX1fVoVtXkj1LuZq0k7q9vEe4T8xMjpkeYtIHY9k0Xhy1Lq/xRlfzGAf9fvf9e+f4r7aR/Sb/
uCZxxugG5niTwLENY1n3NthYL0jvo8Fmdw4Qg0nTCGWlVCws+09K0g9/lx6I9EcuHHemcHO3fOZG
lMc4NaPNozKwnyDMoWUkwiVxyFEPFaQLNYqzjvR+CqrWfhFLo96JWhL+eaDoNuZoBVYQtNH5ZwBL
BoO27Pw10lgcReGlZBz3BLO7T4ddynCx0+eSnw==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
PiP7AjOQqqouyQMoBQqgWIDhUSViq94rIvGiIJ/UKMDspM/yXw1caE8AhWHTjYckC4yLpPAz5P6s
1Z6flzDPrzVwg4e59X2cc4IMCHhedna0rDO804njcc6amRDTeLsMLTkWfvomB4xwszm2AgT+PRnB
WHd09ZUDVFjiBXT+Oa9AicgGJHrX3w823yBPuAa704kje/SzgtiDpcTU1eLmLhLW7LpEd9KIHd9s
ER7Uk9Orws0Kq9PMTqMX4hMn5K5mFakOeOURiEbUjdv5RiIJ2g/PlQXSItM8fHsBTQa6fOaJwQTI
vHwK3a8ZBHpfT1YH+n7wNiNUZwD4SFXm1QVx4g==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Ul5ZfTHJwMctaNhYRortUZizYMPYRef7uYqPSuMkxsArnxI/cjGh+KRMwzV86hyp/6TXSJIjm5ec
2wX2UONdPN+DOJ84jYC4JbgJQrPnTj7ioD8uLX/WlyPcQzyF5keqFgj5eR5s13FskVWCuAWf5m9w
mhFEKFjVXDAr7gVgAJh/hL8P6Psrnf+LGfiM8JhnDepsHEYykGlpD3fzru2BGgqHWqPqFMcnyVGl
vysaIXiJz/eYKvO8RGcgd3DJAM/wPm9A0m/DWcmSnczOgTjoqkHcBg2H5uJMLvufzmjImi6LYEqq
v04ESDEN31cSUzqUYcayvMFOnI/WNsWbFIa5+Q==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 48192)
`pragma protect data_block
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
poDRBLVWulCuNJagUydETopfY2wh0R3Yd22h
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
