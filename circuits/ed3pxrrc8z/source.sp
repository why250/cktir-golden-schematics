
.subckt dut VDD VSS PHIPC off Vi+ Vi- VB1
C1 V_o- net2 2p
I1 VB1 net1 DC 80u
XM1 net1 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=24 nf=6 m=1
XM2 net1 PHIPC net2 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=24 nf=6 m=1
XM3 VSS net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=24 nf=6 m=1
XM4 net2 off VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=24 nf=6 m=1
XM5 V_o- net3 VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=32 nf=8 m=1
XM6 Vo+ net3 VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=32 nf=8 m=1
XM7 V_o- Vi+ net0 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=24 nf=6 m=1
XM8 Vo+ Vi- net0 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=24 nf=6 m=1
XM9 net0 net2 VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=24 nf=6 m=1
R1 net3 V_o- 40k
R2 Vo+ net3 40k
.ends dut
