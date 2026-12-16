
.subckt se2_miller_opamp VDD VSS vinn vinp ibias vout
CC vout net2 1.4pF
XM1 net0 vinn net3 VSS sky130_fd_pr__nfet_01v8_lvt l=1 w=20 nf=4 m=1
XM2 net1 vinp net3 VSS sky130_fd_pr__nfet_01v8_lvt l=1 w=20 nf=4 m=1
XM3 net0 net0 VDD VDD sky130_fd_pr__pfet_01v8_lvt l=2 w=16 nf=4 m=1
XM4 net1 net0 VDD VDD sky130_fd_pr__pfet_01v8_lvt l=2 w=16 nf=4 m=1
XM6 vout net1 VDD VDD sky130_fd_pr__pfet_01v8_lvt l=1 w=80 nf=20 m=1
XMB0 ibias ibias VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=12.8 nf=4 m=1
XMS2 vout ibias VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=192 nf=60 m=1
XMTAIL net3 ibias VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=38.4 nf=12 m=1
RZ net2 net1 3kΩ
.ends se2_miller_opamp
