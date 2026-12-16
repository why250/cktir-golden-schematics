
.subckt dut VDD VSS VI+ VI- VO1+ VO1- V02+ V02- VCM
C1 net10 VI+ 2p
C2 net11 VI- 2p
C3 VO+ net1 2p
C4 net1 VO- 2p
XM1 VBN VCM VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM10 net7 VI- VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM11 VO1- VBP net6 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM12 VO1+ VBP net7 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM13 VO1- VBN net8 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM14 VO1+ VBN net9 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM15 net8 VO1- VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM16 net8 VO1+ VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM17 net9 VO1- VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM18 net9 VO1+ VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM19 V02- net10 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM2 net5 VCM VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM20 V02+ net11 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM21 V02- VO1+ VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM22 V02+ VO1- VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM23 net12 net12 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM24 VO+ net12 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM25 VO- net13 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM26 net13 net13 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM27 net12 V02+ VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM28 VO- V02+ VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM29 VO+ V02- VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM3 net3 VBP VBN VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM30 net13 V02- VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM31 VO+ net14 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM32 VO- net14 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM33 VO+ net14 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM34 VO- net14 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM35 net14 net2 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM36 net2 net2 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM37 net14 VCM VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM38 net2 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM4 net3 VBP net5 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM5 net3 VBN net4 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM6 net3 VBN VBP VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM7 net4 net3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM8 VBP net3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM9 net6 VI+ VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
R1 net0 net10 20k
R2 net0 net11 20k
R3 net0 V02- 20k
R4 net0 V02+ 20k
R5 VO+ net1 20k
R6 net1 VO- 20k
.ends dut
