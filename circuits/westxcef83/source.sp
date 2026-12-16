
.subckt dut VDD VSS
C1 VDD net0 1p
CP VDD net1 1p
ISS net2 VSS DC 200u
L2 VDD net1 1n
LP net0 VDD 1n
XM1 net0 net1 net2 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=20 nf=1 m=1
XM2 net1 net0 net2 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=20 nf=1 m=1
R1 VDD net0 1k
RP VDD net1 1k
.ends dut
