
.subckt dut VDD VSS VB1 VB2 VB3 VB4 Vinp Vinn Von Vop
I1 net2 VSS DC 30u
I2 net3 VSS DC 500u
XM1 net6 VB1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=48 nf=8 m=1
XM10 Vop Vinn net3 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=200 nf=20 m=1
XM11 Von VB4 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=200 nf=20 m=1
XM12 Vop VB4 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=200 nf=20 m=1
XM13 Von net1 VSS VSS sky130_fd_pr__nfet_01v8 l=1.2 w=3 nf=1 m=1
XM14 Vop net0 VSS VSS sky130_fd_pr__nfet_01v8 l=1.2 w=3 nf=1 m=1
XM2 net7 VB1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=48 nf=8 m=1
XM3 net0 VB2 net6 VDD sky130_fd_pr__pfet_01v8 l=0.8 w=48 nf=8 m=1
XM4 net1 VB2 net7 VDD sky130_fd_pr__pfet_01v8 l=0.8 w=48 nf=8 m=1
XM5 net0 VB3 net4 VSS sky130_fd_pr__nfet_01v8 l=0.8 w=24 nf=4 m=1
XM6 net1 VB3 net5 VSS sky130_fd_pr__nfet_01v8 l=0.8 w=24 nf=4 m=1
XM7 net4 Vinp net2 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=4 m=1
XM8 net5 Vinn net2 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=4 m=1
XM9 Von Vinp net3 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=200 nf=20 m=1
.ends dut
