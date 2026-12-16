
.subckt Main VDD VSS Vip Vin Vop Von
I1 net3 net2 DC 200u
XM1 Vop net2 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM2 Von net2 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM3 net2 net2 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM4 net0 Vip Vop VSS sky130_fd_pr__nfet_01v8 l=0.18 w=48 nf=12 m=1
XM5 net1 Vin Von VSS sky130_fd_pr__nfet_01v8 l=0.18 w=48 nf=12 m=1
XM6 net3 net3 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM7 net0 net3 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=36 nf=9 m=1
XM8 net1 net3 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=36 nf=9 m=1
R1 Von Vop 5k
.ends Main
