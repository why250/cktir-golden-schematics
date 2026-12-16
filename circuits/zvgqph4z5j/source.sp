
.subckt Triple_Mirror_gm_Control_Cascode_Miller_Amplifier VDD VSS V- V+ Vo
CM1 net17 Vo 0.6p
CM2 net11 Vo 0.6p
Ib1 VDD net18 DC 2.5u
Ib2 VDD net0 DC 7u
Ib4 net12 VSS DC 2.5u
Ib5 net3 VSS DC 7u
Ib6 net22 VSS DC 2u
XM1 net15 V- net18 VDD sky130_fd_pr__pfet_01v8 l=2 w=30 nf=1 m=1
XM10 net12 net8 VSS VSS sky130_fd_pr__nfet_01v8 l=3 w=45 nf=1 m=2
XM11 net9 net16 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=45 nf=1 m=2
XM12 net11 net16 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=45 nf=1 m=2
XM13 net16 net13 net9 VDD sky130_fd_pr__pfet_01v8 l=2 w=45 nf=1 m=2
XM14 net5 net13 net11 VDD sky130_fd_pr__pfet_01v8 l=2 w=45 nf=1 m=2
XM15 net10 net7 net15 VSS sky130_fd_pr__nfet_01v8 l=2 w=50 nf=1 m=1
XM16 net4 net7 net17 VSS sky130_fd_pr__nfet_01v8 l=2 w=50 nf=1 m=1
XM17 net15 net10 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=30 nf=1 m=1
XM18 net17 net10 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=30 nf=1 m=1
XM19 net5 net0 net4 VSS sky130_fd_pr__nfet_01v8 l=2 w=8 nf=1 m=1
XM2 net17 V+ net18 VDD sky130_fd_pr__pfet_01v8 l=2 w=30 nf=1 m=1
XM20 net4 net3 net5 VDD sky130_fd_pr__pfet_01v8 l=2 w=24 nf=1 m=1
XM21 net2 net2 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=30 nf=1 m=1
XM22 net3 net3 net2 VDD sky130_fd_pr__pfet_01v8 l=2 w=30 nf=1 m=1
XM23 net0 net0 net1 VSS sky130_fd_pr__nfet_01v8 l=2 w=10 nf=1 m=1
XM24 net1 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=10 nf=1 m=1
XM25 Vo net5 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=40 nf=1 m=3
XM26 Vo net4 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=40 nf=1 m=1
XM27 net16 net0 net10 VSS sky130_fd_pr__nfet_01v8 l=2 w=20 nf=1 m=1
XM28 net10 net3 net16 VDD sky130_fd_pr__pfet_01v8 l=2 w=30 nf=1 m=2
XM29 VDD net21 net22 VSS sky130_fd_pr__nfet_01v8 l=2 w=40 nf=1 m=1
XM3 net9 V- net12 VSS sky130_fd_pr__nfet_01v8 l=2 w=10 nf=1 m=1
XM30 net20 net19 net22 VSS sky130_fd_pr__nfet_01v8 l=2 w=40 nf=1 m=1
XM31 net20 net20 VDD VDD sky130_fd_pr__pfet_01v8 l=5 w=3 nf=1 m=1
XM4 net11 V+ net12 VSS sky130_fd_pr__nfet_01v8 l=2 w=10 nf=1 m=1
XM5 net14 net6 net12 VSS sky130_fd_pr__nfet_01v8 l=2 w=30 nf=1 m=1
XM6 net14 net14 VDD VDD sky130_fd_pr__pfet_01v8 l=3 w=30 nf=1 m=1
XM7 net18 net14 VDD VDD sky130_fd_pr__pfet_01v8 l=3 w=45 nf=1 m=2
XM8 net8 net20 net18 VDD sky130_fd_pr__pfet_01v8 l=2 w=45 nf=1 m=2
XM9 net8 net8 VSS VSS sky130_fd_pr__nfet_01v8 l=3 w=30 nf=1 m=1
Vb1 VDD net13 DC 1.3
Vb3 net6 VSS DC 1.2
Vb4 net7 VSS DC 1.2
Vb5 VDD net19 DC 1.3
Vb6 net21 VSS DC 1.8
.ends Triple_Mirror_gm_Control_Cascode_Miller_Amplifier
