
.subckt Multipath_Hybrid_Nested_Miller_Operational_Amplifier VDD VSS Vi+ Vi- Vo
CM1a net3 Vo 1.3p
CM1b Vo net2 1.3p
CM2a net10 net11 .5p
CM2b net10 net12 .5p
CM3 net10 Vo 1.3p
I1 net9 VSS DC 10u
XM100 net4 Vi+ net13 VDD sky130_fd_pr__pfet_01v8 l=2 w=40 nf=1 m=1
XM101 net13 net9 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=2
XM110 net7 Vi- net13 VDD sky130_fd_pr__pfet_01v8 l=2 w=40 nf=1 m=2
XM120 net8 Vi+ net13 VDD sky130_fd_pr__pfet_01v8 l=2 w=40 nf=1 m=1
XM130 net10 net16 net8 VSS sky130_fd_pr__nfet_01v8 l=1 w=50 nf=1 m=1
XM131 net8 net18 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=50 nf=1 m=1
XM140 net3 net16 net4 VSS sky130_fd_pr__nfet_01v8 l=1 w=50 nf=1 m=1
XM141 net4 net18 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=50 nf=1 m=1
XM146 net2 net18 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=50 nf=1 m=1
XM150 net17 net16 net7 VSS sky130_fd_pr__nfet_01v8 l=1 w=50 nf=1 m=2
XM151 net7 net18 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=50 nf=1 m=2
XM160 net10 net17 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=20 nf=1 m=1
XM170 net3 net17 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=20 nf=1 m=1
XM175 net2 net17 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=40 nf=1 m=1
XM180 net17 net17 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=40 nf=1 m=1
XM2 net18 net18 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=25 nf=1 m=1
XM240 net11 net10 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=20 nf=1 m=1
XM241 net11 net18 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=25 nf=1 m=1
XM250 net12 net10 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=20 nf=1 m=1
XM251 net12 net18 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=25 nf=1 m=1
XM3 net9 net9 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=1
XM300 net3 net12 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=2 nf=1 m=1
XM301 net3 net18 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=50 nf=1 m=1
XM310 net2 net11 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=2 nf=1 m=1
XM311 net2 net18 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=50 nf=1 m=1
XM400 Vo net3 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=46.6666666667 nf=1 m=9
XM410 Vo net2 VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=46.6666666667 nf=1 m=3
XM500 net12 net0 net14 VSS sky130_fd_pr__nfet_01v8 l=2 w=4 nf=1 m=1
XM501 net15 net0 net14 VSS sky130_fd_pr__nfet_01v8 l=2 w=4 nf=1 m=1
XM502 net15 net15 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=10 nf=1 m=1
XM503 net3 net15 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=30 nf=1 m=1
XM505 net14 net18 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=50 nf=1 m=1
XM510 net2 net5 net14 VSS sky130_fd_pr__nfet_01v8 l=2 w=2 nf=1 m=1
XM511 net19 net5 net14 VSS sky130_fd_pr__nfet_01v8 l=2 w=2 nf=1 m=1
XM512 net19 net19 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=10 nf=1 m=1
XM513 net2 net19 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=30 nf=1 m=1
XM520 net11 net6 net14 VSS sky130_fd_pr__nfet_01v8 l=2 w=2 nf=1 m=1
XM521 net19 net6 net14 VSS sky130_fd_pr__nfet_01v8 l=2 w=2 nf=1 m=1
XM530 net0 net0 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=3 nf=1 m=1
XM531 net0 net9 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=1
XM540 net5 net5 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=3 nf=1 m=1
XM541 net5 net9 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=2
XM550 net6 net6 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=3 nf=1 m=1
XM560 net1 net3 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=24 nf=1 m=1
XM570 net1 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=4 nf=1 m=1
XM580 net5 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=4 nf=1 m=1
XM590 net6 net2 VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=8 nf=1 m=1
XM591 net6 net9 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=2
XM600 net16 net9 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=1
XM610 net16 net16 VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=2 nf=1 m=1
XM620 net18 net9 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=25 nf=1 m=1
.ends Multipath_Hybrid_Nested_Miller_Operational_Amplifier
