
.subckt Cascaded_Two_Stage_Rail_to_Rail_Operational_Amplifier VDD VSS V- V+ Vo
CM1 net5 Vo 10p
CM2 net4 Vo 10p
Ib1 VDD net14 DC 10u
Ib2 net9 VSS DC 10u
Ib3 net11 VSS DC 10u
Ib4 net13 VSS DC 10u
Ib5 net3 VSS DC 10u
Ib6 net4 VSS DC 10u
Ib7 VDD net5 DC 10u
Ib8 VDD net0 DC 10u
XM1 net7 V- net9 VSS sky130_fd_pr__nfet_01v8 l=1 w=4 nf=1 m=1
XM11 net7 net12 VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=10 nf=1 m=1
XM12 net8 net12 VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=10 nf=1 m=1
XM13 net12 net10 net7 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=10 nf=1 m=1
XM14 net4 net10 net8 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=10 nf=1 m=1
XM15 net12 net6 net11 VSS sky130_fd_pr__nfet_01v8 l=1 w=4 nf=1 m=1
XM16 net4 net6 net13 VSS sky130_fd_pr__nfet_01v8 l=1 w=4 nf=1 m=1
XM19 net5 net0 net4 VSS sky130_fd_pr__nfet_01v8 l=1 w=4 nf=1 m=1
XM2 net8 V+ net9 VSS sky130_fd_pr__nfet_01v8 l=1 w=4 nf=1 m=1
XM20 net4 net3 net5 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=10 nf=1 m=1
XM21 net2 net2 VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=10 nf=1 m=1
XM22 net3 net3 net2 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=10 nf=1 m=1
XM23 net0 net0 net1 VSS sky130_fd_pr__nfet_01v8 l=1 w=4 nf=1 m=1
XM24 net1 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=4 nf=1 m=1
XM25 Vo net5 VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=10 nf=1 m=1
XM26 Vo net4 VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=4 nf=1 m=1
XM3 net11 V- net14 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=10 nf=1 m=1
XM4 net13 V+ net14 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=10 nf=1 m=1
Vb1 VDD net10 DC 1.05
Vb4 net6 VSS DC 0.95
.ends Cascaded_Two_Stage_Rail_to_Rail_Operational_Amplifier
