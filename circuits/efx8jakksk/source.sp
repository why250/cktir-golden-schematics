
.subckt ota_5t VDD VSS vinp vinn vout ibias
XM1 net0 vinp net1 VSS sky130_fd_pr__nfet_01v8 l=1 w=96 nf=12 m=1
XM2 vout vinn net1 VSS sky130_fd_pr__nfet_01v8 l=1 w=96 nf=12 m=1
XM3 net0 net0 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=64 nf=8 m=1
XM4 vout net0 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=64 nf=8 m=1
XM5 net1 ibias VSS VSS sky130_fd_pr__nfet_01v8 l=3 w=200 nf=20 m=1
XM6 ibias ibias VSS VSS sky130_fd_pr__nfet_01v8 l=3 w=60 nf=6 m=1
.ends ota_5t
