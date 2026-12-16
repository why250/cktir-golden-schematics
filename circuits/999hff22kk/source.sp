
.subckt Gain_Boosted_Multiple_Input_Pair_Rail_to_Rail_Amplifier VDD VSS V- V+ Vo
CG1 VDD net12 .5p
CG2 net9 VSS .5p
CM1 net25 Vo 1.5p
CM2 Vo net24 1.5p
CM3 net28 Vo 2.5p
CM4 Vo net20 2.5p
I_M43 net5 VSS DC 10u
Ib107 VDD net30 DC 10u
Ib1113 VDD net26 DC 10u
Ib1117 net23 VSS DC 10u
Ib117 net18 VSS DC 10u
Ib223 net15 VSS DC 10u
Ib227 VDD net14 DC 10u
Ib33 net1 VSS DC 10u
Ib37 VDD net3 DC 10u
Ib47 VDD net7 DC 10u
Ib53 VDD net8 DC 18u
Ib551 net10 VSS DC 10u
Ib554 net12 VSS DC 13u
Ib555 VDD net13 DC 10u
Ib558 VDD net9 DC 13u
Ib57 net11 VSS DC 18u
XM108 net30 net30 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=3 w=3 nf=1 m=1
XM109 net29 net30 net23 VSS sky130_fd_pr__nfet_g5v0d10v5 l=4 w=40 nf=1 m=2
XM11 net19 V- net17 VDD sky130_fd_pr__pfet_g5v0d10v5 l=4 w=45 nf=1 m=4
XM110 net29 net29 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=3 w=30 nf=1 m=1
XM111 net17 net29 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=3 w=30 nf=1 m=1
XM113 net31 net18 net26 VDD sky130_fd_pr__pfet_g5v0d10v5 l=4 w=48 nf=1 m=5
XM114 net31 net31 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=3 w=30 nf=1 m=1
XM115 net16 net31 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=3 w=30 nf=1 m=1
XM116 net18 net18 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=3 w=9 nf=1 m=1
XM12 net20 V+ net17 VDD sky130_fd_pr__pfet_g5v0d10v5 l=4 w=45 nf=1 m=4
XM13 net19 V- net26 VDD sky130_fd_pr__pfet_g5v0d10v5 l=4 w=45 nf=1 m=4
XM14 net20 V+ net26 VDD sky130_fd_pr__pfet_g5v0d10v5 l=4 w=45 nf=1 m=4
XM15 net27 V- net16 VSS sky130_fd_pr__nfet_g5v0d10v5 l=4 w=30 nf=1 m=2
XM16 net28 V+ net16 VSS sky130_fd_pr__nfet_g5v0d10v5 l=4 w=30 nf=1 m=2
XM17 net27 V- net23 VSS sky130_fd_pr__nfet_g5v0d10v5 l=4 w=30 nf=1 m=2
XM18 net28 V+ net23 VSS sky130_fd_pr__nfet_g5v0d10v5 l=4 w=30 nf=1 m=2
XM20 net27 net22 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=2 w=30 nf=1 m=2
XM21 net28 net22 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=2 w=30 nf=1 m=2
XM22 net22 net15 net27 VDD sky130_fd_pr__pfet_g5v0d10v5 l=1 w=50 nf=1 m=1
XM222 net15 net15 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=3 w=8 nf=1 m=1
XM226 net14 net14 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=3 w=5 nf=1 m=1
XM23 net25 net12 net28 VDD sky130_fd_pr__pfet_g5v0d10v5 l=1 w=50 nf=1 m=1
XM24 net19 net21 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=20 nf=1 m=1
XM25 net20 net21 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=20 nf=1 m=1
XM26 net21 net14 net19 VSS sky130_fd_pr__nfet_g5v0d10v5 l=1 w=50 nf=1 m=1
XM27 net24 net9 net20 VSS sky130_fd_pr__nfet_g5v0d10v5 l=1 w=50 nf=1 m=1
XM30 net0 net0 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=2 w=24 nf=1 m=1
XM31 net1 net1 net0 VDD sky130_fd_pr__pfet_g5v0d10v5 l=2 w=40 nf=1 m=4
XM32 net21 net1 net22 VDD sky130_fd_pr__pfet_g5v0d10v5 l=2 w=47.25 nf=1 m=4
XM34 net2 net2 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=8 nf=1 m=1
XM35 net3 net3 net2 VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=30 nf=1 m=2
XM36 net22 net3 net21 VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=31.5 nf=1 m=2
XM40 net4 net4 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=2 w=30 nf=1 m=2
XM41 net5 net5 net4 VDD sky130_fd_pr__pfet_g5v0d10v5 l=2 w=30 nf=1 m=2
XM42 net24 net5 net25 VDD sky130_fd_pr__pfet_g5v0d10v5 l=2 w=31.5 nf=1 m=2
XM44 net6 net6 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=20 nf=1 m=1
XM45 net7 net7 net6 VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=20 nf=1 m=1
XM46 net25 net7 net24 VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=21 nf=1 m=1
XM51 net8 net28 net10 VSS sky130_fd_pr__nfet_g5v0d10v5 l=4 w=15 nf=1 m=1
XM52 VDD net27 net10 VSS sky130_fd_pr__nfet_g5v0d10v5 l=4 w=15 nf=1 m=1
XM54 net12 net15 net8 VDD sky130_fd_pr__pfet_g5v0d10v5 l=1 w=50 nf=1 m=1
XM55 net11 net20 net13 VDD sky130_fd_pr__pfet_g5v0d10v5 l=4 w=45 nf=1 m=1
XM56 VSS net19 net13 VDD sky130_fd_pr__pfet_g5v0d10v5 l=4 w=45 nf=1 m=1
XM58 net9 net14 net11 VSS sky130_fd_pr__nfet_g5v0d10v5 l=1 w=50 nf=1 m=1
XM60 Vo net24 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=50 nf=1 m=8
XM65 Vo net25 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=2 w=50 nf=1 m=24
.ends Gain_Boosted_Multiple_Input_Pair_Rail_to_Rail_Amplifier
