
.subckt Main VDD VSS Vin Vcas Vout Vb
C1 net0 Vin 1p
C2 Vout net1 1p
C3 VSS Vout 1p
L1 net4 net0 1n
L2 VDD net1 1n
L3 net2 VSS 1n
XM1 net3 net4 net2 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM2 net1 Vcas net3 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
R1 net4 Vb 1k
.ends Main
