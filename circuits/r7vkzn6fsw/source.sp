
.subckt Main VDD VSS A B IBias
XM1 net4 IBias VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=4 nf=2 m=1
XM10 A net3 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=8 nf=4 m=1
XM11 B net2 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=8 nf=4 m=1
XM12 IBias IBias VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=4 nf=2 m=1
XM2 net1 A net4 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=8 nf=4 m=1
XM3 net0 B net4 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=8 nf=4 m=1
XM4 net1 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=4 nf=2 m=1
XM5 net0 net0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=4 nf=2 m=1
XM6 net3 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=4 nf=2 m=1
XM7 net2 net0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=4 nf=2 m=1
XM8 net3 net3 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=4 nf=2 m=1
XM9 net2 net2 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=4 nf=2 m=1
.ends Main
