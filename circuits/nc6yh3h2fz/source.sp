
.subckt Three_Stage_Operational_Amplifier_with_Intermediate_Stage VDD VSS V- V+ Vo
CM1 net5 Vo 10p
CM2 net4 Vo 10p
CM3 net16 Vo 10p
CM4 net6 VSS 10p
Ib1 VDD net15 DC 10u
Ib10 VDD net5 DC 5u
Ib2 net11 VSS DC 10u
Ib3 VDD net9 DC 10u
Ib4 VDD net10 DC 10u
Ib5 net3 VSS DC 10u
Ib6 net4 VSS DC 10u
Ib7 VDD net5 DC 10u
Ib8 VDD net0 DC 10u
Ib9 net7 VSS DC 10u
XM1 net9 V- net11 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM11 net13 net7 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=10 nf=2 m=1
XM12 net14 net7 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=10 nf=2 m=1
XM13 net6 net12 net9 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=20 nf=2 m=1
XM14 net16 net12 net10 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=20 nf=2 m=1
XM15 net6 net8 net13 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=10 nf=2 m=1
XM16 net16 net8 net14 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=10 nf=2 m=1
XM19 net5 net0 net4 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=10 nf=2 m=1
XM2 net10 V+ net11 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM20 net4 net3 net5 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=20 nf=2 m=1
XM21 net2 net2 VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=20 nf=2 m=1
XM22 net3 net3 net2 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=20 nf=2 m=1
XM23 net0 net0 net1 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=10 nf=2 m=1
XM24 net1 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=10 nf=2 m=1
XM25 Vo net5 VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=80 nf=8 m=1
XM26 Vo net4 VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=40 nf=4 m=1
XM3 net13 V- net15 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=20 nf=2 m=1
XM31 net5 net6 net7 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=10 nf=2 m=1
XM32 VDD net16 net7 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=10 nf=2 m=1
XM4 net14 V+ net15 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=20 nf=2 m=1
Vb1 VDD net12 DC 0.90
Vb4 net8 VSS DC 0.85
.ends Three_Stage_Operational_Amplifier_with_Intermediate_Stage
