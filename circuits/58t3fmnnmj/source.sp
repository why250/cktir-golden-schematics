
.subckt boot_drv VDD VSS CLK VG VIN
C_BOOT net0 CBB 1pF
XM13 VG VDD CLKP VSS sky130_fd_pr__nfet_01v8 l=0.15 w=16 nf=8 m=1
XMBPP VG CG net0 net0 sky130_fd_pr__pfet_01v8 l=0.15 w=8 nf=4 m=1
XMDCHG CBB CLKN VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=8 nf=4 m=1
XMGTRK CG CLKP CBB VSS sky130_fd_pr__nfet_01v8 l=0.15 w=16 nf=8 m=1
XMINVN_N CLKN CLK VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=8 nf=4 m=1
XMINVN_P CLKN CLK VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=8 nf=4 m=1
XMINVP_N CLKP CLKN VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=8 nf=4 m=1
XMINVP_P CLKP CLKN VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=8 nf=4 m=1
XMLIM VDD VG net0 net0 sky130_fd_pr__pfet_01v8 l=0.15 w=8 nf=4 m=1
XMPCHG CG CLKP VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=8 nf=4 m=1
XMPRE VDD CLK VG VSS sky130_fd_pr__nfet_01v8 l=0.15 w=16 nf=8 m=1
XMPVIN CBB VG VIN VSS sky130_fd_pr__nfet_01v8 l=0.15 w=16 nf=8 m=1
.ends boot_drv

.subckt clk_inv_s vdd vss a y
XMN y a vss vss sky130_fd_pr__nfet_01v8 l=0.15 w=4 nf=2 m=1
XMP y a vdd vdd sky130_fd_pr__pfet_01v8 l=0.15 w=4 nf=2 m=1
.ends clk_inv_s

.subckt clk_inv_e vdd vss a y
XMN y a vss vss sky130_fd_pr__nfet_01v8 l=0.15 w=4 nf=2 m=1
XMP y a vdd vdd sky130_fd_pr__pfet_01v8 l=0.15 w=8 nf=4 m=1
.ends clk_inv_e

.subckt clk_nand vdd vss a b y
XMN1 y a net0 vss sky130_fd_pr__nfet_01v8 l=0.15 w=4 nf=2 m=1
XMN2 net0 b vss vss sky130_fd_pr__nfet_01v8 l=0.15 w=4 nf=2 m=1
XMP1 y a vdd vdd sky130_fd_pr__pfet_01v8 l=0.15 w=4 nf=2 m=1
XMP2 y b vdd vdd sky130_fd_pr__pfet_01v8 l=0.15 w=4 nf=2 m=1
.ends clk_nand

.subckt clk_nand_o vdd vss a b y
XMN1 y a net0 vss sky130_fd_pr__nfet_01v8 l=0.15 w=8 nf=4 m=1
XMN2 net0 b vss vss sky130_fd_pr__nfet_01v8 l=0.15 w=8 nf=4 m=1
XMP1 y a vdd vdd sky130_fd_pr__pfet_01v8 l=0.15 w=8 nf=4 m=1
XMP2 y b vdd vdd sky130_fd_pr__pfet_01v8 l=0.15 w=8 nf=4 m=1
.ends clk_nand_o

.subckt bottom_plate_sampler VDD VSS clk vinp vinn vsp vsn vtopp vtopn vcm
C_N vsn vtopn 1pF
C_P vsp vtopp 1pF
XM_CM_N vtopn vg vcm VSS sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=2 m=1
XM_CM_P vtopp vg vcm VSS sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=2 m=1
XM_N vsn vgn vinn VSS sky130_fd_pr__nfet_01v8 l=0.15 w=16 nf=8 m=1
XM_P vsp vgp vinp VSS sky130_fd_pr__nfet_01v8 l=0.15 w=16 nf=8 m=1
XM_TS vtopp vg vtopn VSS sky130_fd_pr__nfet_01v8 l=0.15 w=20 nf=20 m=1
XB_CM VDD VSS clkse vg vcm boot_drv
XB_N VDD VSS clks vgn vinn boot_drv
XB_P VDD VSS clks vgp vinp boot_drv
XD11 VDD VSS clkse net11 clk_inv_s
XD12 VDD VSS net11 net7 clk_inv_s
XD21 VDD VSS phi2e net9 clk_inv_s
XD22 VDD VSS net9 net4 clk_inv_s
XF11 VDD VSS net8 net6 clk_inv_s
XF12 VDD VSS net6 fb1 clk_inv_s
XF21 VDD VSS net2 net1 clk_inv_s
XF22 VDD VSS net1 fb2 clk_inv_s
XI0 VDD VSS clk net0 clk_inv_s
XI1 VDD VSS net0 net10 clk_inv_s
XI2 VDD VSS net7 net8 clk_inv_s
XI3 VDD VSS net4 net2 clk_inv_s
XIE1 VDD VSS net3 clkse clk_inv_e
XIE2 VDD VSS net5 phi2e clk_inv_e
XN1 VDD VSS net10 fb2 net3 clk_nand
XN2 VDD VSS net0 fb1 net5 clk_nand
XO1 VDD VSS net8 net3 clks clk_nand_o
XO2 VDD VSS net2 net5 phi2 clk_nand_o
.ends bottom_plate_sampler
