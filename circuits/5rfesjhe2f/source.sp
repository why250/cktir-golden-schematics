
.subckt Main VDD VSS
XM1 net1 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=4 nf=2 m=1
XM2 net2 net1 net0 VSS sky130_fd_pr__nfet_01v8 l=2 w=16 nf=8 m=1
XM3 net2 net2 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=16 nf=8 m=1
XM4 net1 net2 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=16 nf=8 m=1
XM5 net2 net2 net1 VSS sky130_fd_pr__nfet_01v8 l=1 w=1 nf=1 m=1
R1 net0 VSS 8k
.ends Main
