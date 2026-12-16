
.subckt dut VDD VSS C A B Sum Cout
XM1 net0 B A VDD sky130_fd_pr__pfet_01v8 l=0.15 w=2 nf=1 m=1
XM10 Cout net0 A VDD sky130_fd_pr__pfet_01v8 l=0.15 w=2 nf=1 m=1
XM2 net0 A B VDD sky130_fd_pr__pfet_01v8 l=0.15 w=2 nf=1 m=1
XM3 net1 B A VSS sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=1 m=1
XM4 net1 A B VSS sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=1 m=1
XM5 Sum net0 C VDD sky130_fd_pr__pfet_01v8 l=0.15 w=2 nf=1 m=1
XM6 Sum C net1 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=1 m=1
XM7 Sum C net0 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=2 nf=1 m=1
XM8 Cout net1 C VDD sky130_fd_pr__pfet_01v8 l=0.15 w=2 nf=1 m=1
XM9 net0 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=1 m=1
.ends dut
