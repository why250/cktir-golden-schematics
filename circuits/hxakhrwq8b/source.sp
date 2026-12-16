
.subckt Main VSS Vo
C1 net4 VSS 10p
C2 Vo VSS 20p
C3 net3 net0 10p
C4 net1 net5 10p
C5 net3 net2 10p
C6 net6 net5 10p
XM1 VSS net0 net1 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=16 nf=4 m=1
XM2 net4 net1 net0 net4 sky130_fd_pr__pfet_01v8 l=0.15 w=32 nf=8 m=1
XM3 net0 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=16 nf=4 m=1
XM4 net1 net0 net4 net4 sky130_fd_pr__pfet_01v8 l=0.15 w=32 nf=8 m=1
XM5 net4 net2 net6 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=16 nf=4 m=1
XM6 Vo net6 net2 Vo sky130_fd_pr__pfet_01v8 l=0.15 w=32 nf=8 m=1
XM7 net2 net6 net4 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=16 nf=4 m=1
XM8 net6 net2 Vo Vo sky130_fd_pr__pfet_01v8 l=0.15 w=32 nf=8 m=1
R1 Vo VSS 100k
V1 net3 net5 DC 0 sin=0 1.2 100meg
.ends Main
