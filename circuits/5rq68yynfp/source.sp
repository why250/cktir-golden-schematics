
.subckt dut VDD VSS IN OUT
XM1 net0 net1 IN VSS sky130_fd_pr__nfet_01v8 l=0.25 w=20 nf=4 m=1
XM2 VDD net0 OUT VSS sky130_fd_pr__nfet_01v8 l=0.25 w=20 nf=4 m=1
XMB net1 IN VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=30 nf=6 m=1
RB VDD net1 4.7k
RD VDD net0 8.2k
RS OUT VSS 2.7k
RSS IN VSS 6.8k
.ends dut
