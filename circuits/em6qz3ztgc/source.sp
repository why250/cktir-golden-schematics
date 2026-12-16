
.subckt dut VDD VSS VB D DB VoutB Vout
I1 net2 VSS DC 300u
XM1 net0 D net2 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=6 nf=2 m=1
XM2 net1 DB net2 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=6 nf=2 m=1
XM3 Vout net0 net3 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=8 nf=2 m=1
XM4 VoutB net1 net3 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=8 nf=2 m=1
XM5 net3 VB VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
R1 VDD net4 1k
R2 net4 net0 1k
R3 net4 net1 1k
R4 VDD Vout 1k
R5 VDD VoutB 1k
.ends dut
