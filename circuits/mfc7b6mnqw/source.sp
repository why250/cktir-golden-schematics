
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
