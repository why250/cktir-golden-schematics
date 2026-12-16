
.subckt dut VDD VSS Y X Z
C1 X VSS 50f
C2 net8 VSS 50f
I1 VDD net5 DC 80u
I2 VDD net9 DC 30u
I3 net0 VSS DC 30u
I4 VDD net13 DC 80u
I5 net1 VSS DC 30u
I6 VDD net10 DC 30u
XM1 net5 net5 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=6 m=1
XM10 VDD net14 net11 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=6 m=1
XM11 VSS net14 net12 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=48 nf=12 m=1
XM12 net11 net9 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=6 m=1
XM13 VDD net12 net2 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=64 nf=16 m=1
XM14 VSS net11 net2 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=96 nf=16 m=1
XM15 net13 net13 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=6 m=1
XM16 net17 net13 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=6 m=1
XM17 net16 Z net17 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=64 nf=16 m=1
XM18 net8 net3 net17 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=64 nf=16 m=1
XM19 net16 net16 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=48 nf=12 m=1
XM2 net15 net5 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=6 m=1
XM20 net8 net16 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=48 nf=12 m=1
XM21 net16 net2 net18 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=64 nf=16 m=1
XM22 net8 X net18 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=64 nf=16 m=1
XM23 net18 net13 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=6 m=1
XM24 VDD net6 net3 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=64 nf=16 m=1
XM25 net6 net1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=48 nf=12 m=1
XM26 net1 net1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=48 nf=12 m=1
XM27 VSS net8 net6 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=48 nf=12 m=1
XM28 VSS net7 net3 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=96 nf=16 m=1
XM29 VDD net8 net7 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=6 m=1
XM3 net4 Y net15 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=64 nf=16 m=1
XM30 net7 net10 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=6 m=1
XM31 net10 net10 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=6 m=1
XM4 net14 X net15 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=64 nf=16 m=1
XM5 net4 net4 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=48 nf=12 m=1
XM6 net14 net4 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=48 nf=12 m=1
XM7 net9 net9 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=6 m=1
XM8 net0 net0 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=48 nf=12 m=1
XM9 net12 net0 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=48 nf=12 m=1
R1 net2 X 2k
R2 net3 Z 2k
.ends dut
