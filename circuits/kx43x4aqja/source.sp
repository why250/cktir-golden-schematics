
.subckt Main VDD VSS Vinp Vinn Vctrlp Vctrln Voutp Voutn
I1 net5 VSS DC 200u
Iss net2 VSS DC 200u
XM1 Voutn Vinn net1 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=8 nf=2 m=1
XM2 Voutp Vinp net1 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=8 nf=2 m=1
XM3 Voutp net3 net4 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=8 nf=2 m=1
XM4 Voutn net0 net4 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=8 nf=2 m=1
XM5 net3 Vinn net5 VSS sky130_fd_pr__nfet_01v8 l=0.35 w=16 nf=4 m=1
XM6 net0 Vinp net5 VSS sky130_fd_pr__nfet_01v8 l=0.35 w=16 nf=4 m=1
XM7 net4 Vctrlp net2 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=8 nf=2 m=1
XM8 net1 Vctrln net2 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=8 nf=2 m=1
R1 VDD Voutp 2k
R2 VDD Voutn 2k
R3 VDD net3 4k
R4 VDD net0 4k
.ends Main
