
.subckt neural_amp VDD VSS vout vref vcm vin
C1 vx vin 20pF
C2 vout vx 200fF
C3 vref vy 20pF
C4 vcm vy 200fF
Cc vout net7 12pF
IREF vbp VSS DC 2uA
XM1 net5 vx net6 VDD sky130_fd_pr__pfet_01v8_lvt l=2 w=200 nf=40 m=1
XM2 net7 vy net6 VDD sky130_fd_pr__pfet_01v8_lvt l=2 w=200 nf=40 m=1
XM3 net5 net5 net0 VSS sky130_fd_pr__nfet_01v8 l=4 w=32 nf=8 m=1
XM4 net7 net5 net2 VSS sky130_fd_pr__nfet_01v8 l=4 w=32 nf=8 m=1
XM5 net6 vbp VDD VDD sky130_fd_pr__pfet_01v8_lvt l=4 w=96 nf=24 m=1
XM6 vout net7 net1 VSS sky130_fd_pr__nfet_01v8 l=4 w=16 nf=4 m=1
XM7 vout vbp VDD VDD sky130_fd_pr__pfet_01v8_lvt l=4 w=24 nf=6 m=1
XM8 vbp vbp VDD VDD sky130_fd_pr__pfet_01v8_lvt l=4 w=24 nf=6 m=1
XMa vx net4 net4 net4 sky130_fd_pr__pfet_01v8 l=1 w=1 nf=1 m=1
XMb net4 net4 vout net4 sky130_fd_pr__pfet_01v8 l=1 w=1 nf=1 m=1
XMc vy net3 net3 net3 sky130_fd_pr__pfet_01v8 l=1 w=1 nf=1 m=1
XMd net3 net3 vcm net3 sky130_fd_pr__pfet_01v8 l=1 w=1 nf=1 m=1
XR3 net0 VSS VSS sky130_fd_pr__res_xhigh_po w=0.35 l=5
XR4 net2 VSS VSS sky130_fd_pr__res_xhigh_po w=0.35 l=5
XR6 net1 VSS VSS sky130_fd_pr__res_xhigh_po w=0.35 l=10
.ends neural_amp
