
.subckt dut VDD VSS A B OUT
CF OUT VSS 1p
RF net1 OUT 15k
XN0 net1 A net0 VSS sky130_fd_pr__nfet_01v8 l=0.18 w=8 nf=2 m=1
XN1 net0 B VSS VSS sky130_fd_pr__nfet_01v8 l=0.18 w=8 nf=2 m=1
XP0 net1 A VDD VDD sky130_fd_pr__pfet_01v8 l=0.18 w=16 nf=4 m=1
XP1 net1 B VDD VDD sky130_fd_pr__pfet_01v8 l=0.18 w=16 nf=4 m=1
.ends dut
