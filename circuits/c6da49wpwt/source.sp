
.subckt Electronic_Zener_gm_Control_Rail_to_Rail_Amplifier VDD VSS V- V+ Vo
CM1 net0 Vo 2p
CM2 net1 Vo 2p
Ibias VDD net7 DC 10u
XM1 net7 net7 net6 VSS sky130_fd_pr__nfet_01v8 l=3 w=30 nf=1 m=1
XM10 net19 net14 VDD VDD sky130_fd_pr__pfet_01v8 l=3 w=48 nf=1 m=1
XM11 net16 V- net19 VDD sky130_fd_pr__pfet_01v8 l=6 w=30 nf=1 m=2
XM12 net18 V+ net19 VDD sky130_fd_pr__pfet_01v8 l=6 w=30 nf=1 m=2
XM13 net10 V- net13 VSS sky130_fd_pr__nfet_01v8 l=6 w=20 nf=1 m=1
XM14 net12 V+ net13 VSS sky130_fd_pr__nfet_01v8 l=6 w=20 nf=1 m=1
XM15 net26 net26 net13 VSS sky130_fd_pr__nfet_01v8 l=6 w=20 nf=1 m=1
XM16 net26 net26 net19 VDD sky130_fd_pr__pfet_01v8 l=6 w=30 nf=1 m=2
XM17 net25 net26 net13 VSS sky130_fd_pr__nfet_01v8 l=6 w=20 nf=1 m=1
XM18 net24 net25 net19 VDD sky130_fd_pr__pfet_01v8 l=6 w=30 nf=1 m=2
XM19 net13 net15 net25 VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=2
XM2 net6 net6 VSS VSS sky130_fd_pr__nfet_01v8 l=3 w=30 nf=1 m=1
XM21 net10 net17 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=45 nf=1 m=1
XM22 net12 net17 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=45 nf=1 m=1
XM23 net17 net15 net10 VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=2
XM24 net1 net15 net12 VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=2
XM25 net11 net9 net16 VSS sky130_fd_pr__nfet_01v8 l=2 w=30 nf=1 m=2
XM26 net0 net9 net18 VSS sky130_fd_pr__nfet_01v8 l=2 w=30 nf=1 m=2
XM27 net16 net11 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=15 nf=1 m=1
XM28 net18 net11 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=15 nf=1 m=1
XM3 net8 net6 VSS VSS sky130_fd_pr__nfet_01v8 l=3 w=30 nf=1 m=1
XM30 net20 net14 VDD VDD sky130_fd_pr__pfet_01v8 l=3 w=10 nf=1 m=1
XM31 Vo net0 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=40 nf=1 m=3
XM32 net1 net20 net0 VSS sky130_fd_pr__nfet_01v8 l=2 w=16 nf=1 m=1
XM33 net20 net20 net21 VSS sky130_fd_pr__nfet_01v8 l=2 w=6 nf=1 m=1
XM34 net21 net21 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=16 nf=1 m=1
XM35 Vo net1 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=45 nf=1 m=8
XM36 net0 net22 net1 VDD sky130_fd_pr__pfet_01v8 l=2 w=48 nf=1 m=1
XM37 net22 net22 net23 VDD sky130_fd_pr__pfet_01v8 l=2 w=18 nf=1 m=1
XM38 net23 net23 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=48 nf=1 m=1
XM39 net22 net6 VSS VSS sky130_fd_pr__nfet_01v8 l=3 w=10 nf=1 m=1
XM4 net14 net7 net8 VSS sky130_fd_pr__nfet_01v8 l=3 w=30 nf=1 m=1
XM40 net2 net14 VDD VDD sky130_fd_pr__pfet_01v8 l=3 w=10 nf=1 m=1
XM41 net3 net3 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=5 nf=1 m=1
XM42 net2 net2 net3 VSS sky130_fd_pr__nfet_01v8 l=2 w=36 nf=1 m=1
XM43 net17 net2 net11 VSS sky130_fd_pr__nfet_01v8 l=2 w=50 nf=1 m=1
XM44 net5 net5 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=15 nf=1 m=1
XM45 net4 net4 net5 VDD sky130_fd_pr__pfet_01v8 l=2 w=36 nf=1 m=3
XM46 net11 net4 net17 VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=3
XM47 net4 net6 VSS VSS sky130_fd_pr__nfet_01v8 l=3 w=20 nf=1 m=1
XM5 net14 net14 VDD VDD sky130_fd_pr__pfet_01v8 l=3 w=30 nf=1 m=1
XM7 net25 net14 VDD VDD sky130_fd_pr__pfet_01v8 l=3 w=6 nf=1 m=1
XM8 net24 net6 VSS VSS sky130_fd_pr__nfet_01v8 l=3 w=6 nf=1 m=1
XM9 net13 net6 VSS VSS sky130_fd_pr__nfet_01v8 l=3 w=48 nf=1 m=1
Vb1 VDD net15 DC 1.5
Vb2 net9 VSS DC 1.5
.ends Electronic_Zener_gm_Control_Rail_to_Rail_Amplifier
