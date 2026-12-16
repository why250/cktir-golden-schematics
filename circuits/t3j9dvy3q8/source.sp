
.subckt Hybrid_Nested_Miller_Four_Stage_Operational_Amplifier VDD VSS Vi+ Vi- Vo
CM1a net3 Vo 1.3p
CM1b Vo net2 1.3p
CM2a net12 net13 .5p
CM2b net12 net14 .5p
CM3 net12 Vo 1.3p
I1 net11 VSS DC 10u
XM101 net15 net11 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=2 w=50 nf=1 m=2
XM110 net6 Vi- net15 VDD sky130_fd_pr__pfet_g5v0d10v5 l=4 w=10 nf=1 m=1
XM120 net7 Vi+ net15 VDD sky130_fd_pr__pfet_g5v0d10v5 l=4 w=10 nf=1 m=1
XM130 net12 net8 net7 VSS sky130_fd_pr__nfet_g5v0d10v5 l=1 w=50 nf=1 m=1
XM131 net7 net10 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=50 nf=1 m=1
XM150 net9 net8 net6 VSS sky130_fd_pr__nfet_g5v0d10v5 l=1 w=50 nf=1 m=2
XM151 net6 net10 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=50 nf=1 m=2
XM160 net12 net9 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=2 w=20 nf=1 m=1
XM180 net9 net9 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=2 w=40 nf=1 m=1
XM2 net10 net10 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=25 nf=1 m=1
XM240 net13 net12 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=2 w=20 nf=1 m=1
XM241 net13 net10 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=25 nf=1 m=1
XM250 net14 net12 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=2 w=20 nf=1 m=1
XM251 net14 net10 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=25 nf=1 m=1
XM3 net11 net11 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=2 w=50 nf=1 m=1
XM300 net3 net14 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=2 w=2 nf=1 m=1
XM301 net3 net10 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=50 nf=1 m=1
XM310 net2 net13 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=2 w=2 nf=1 m=1
XM311 net2 net10 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=50 nf=1 m=1
XM400 Vo net3 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=1 w=46.6666666667 nf=1 m=9
XM410 Vo net2 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=1 w=46.6666666667 nf=1 m=3
XM500 net14 net0 net16 VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=4 nf=1 m=1
XM501 net17 net0 net16 VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=4 nf=1 m=1
XM502 net17 net17 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=2 w=10 nf=1 m=1
XM503 net3 net17 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=2 w=30 nf=1 m=1
XM505 net16 net10 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=50 nf=1 m=1
XM510 net2 net4 net16 VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=2 nf=1 m=1
XM511 net18 net4 net16 VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=2 nf=1 m=1
XM512 net18 net18 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=2 w=10 nf=1 m=1
XM513 net2 net18 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=2 w=30 nf=1 m=1
XM520 net13 net5 net16 VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=2 nf=1 m=1
XM521 net18 net5 net16 VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=2 nf=1 m=1
XM530 net0 net0 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=3 nf=1 m=1
XM531 net0 net11 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=2 w=50 nf=1 m=1
XM540 net4 net4 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=3 nf=1 m=1
XM541 net4 net11 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=2 w=50 nf=1 m=2
XM550 net5 net5 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=3 nf=1 m=1
XM560 net1 net3 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=1 w=24 nf=1 m=1
XM570 net1 net1 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=4 nf=1 m=1
XM580 net4 net1 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=4 nf=1 m=1
XM590 net5 net2 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=1 w=8 nf=1 m=1
XM591 net5 net11 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=2 w=50 nf=1 m=2
XM600 net8 net11 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=2 w=50 nf=1 m=1
XM610 net8 net8 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=1 w=2 nf=1 m=1
XM620 net10 net11 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=2 w=25 nf=1 m=1
.ends Hybrid_Nested_Miller_Four_Stage_Operational_Amplifier
