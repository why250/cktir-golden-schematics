
.subckt Compact_Amplifier_with_Separate_Bias_Summing_Branches VDD VSS V- V+ Vo
CM1 net5 Vo 10p
CM2 net4 Vo 10p
Ib1 VDD net15 DC 10u
Ib2 net10 VSS DC 10u
Ib3 VDD net8 DC 10u
Ib4 net13 VSS DC 10u
Ib5 net3 VSS DC 10u
Ib8 VDD net0 DC 10u
XM1 net7 V- net10 VSS sky130_fd_pr__nfet_g5v0d10v5 l=0.5
XM11 net7 net13 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=0.5
XM12 net9 net13 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=0.5
XM13 net13 net11 net7 VDD sky130_fd_pr__pfet_g5v0d10v5 l=0.5
XM14 net5 net11 net9 VDD sky130_fd_pr__pfet_g5v0d10v5 l=0.5
XM15 net8 net6 net12 VSS sky130_fd_pr__nfet_g5v0d10v5 l=0.5
XM16 net4 net6 net14 VSS sky130_fd_pr__nfet_g5v0d10v5 l=0.5
XM17 net12 net8 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=0.5
XM18 net14 net8 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=0.5
XM19 net5 net0 net4 VSS sky130_fd_pr__nfet_g5v0d10v5 l=0.5
XM2 net9 V+ net10 VSS sky130_fd_pr__nfet_g5v0d10v5 l=0.5
XM20 net4 net3 net5 VDD sky130_fd_pr__pfet_g5v0d10v5 l=0.5
XM21 net2 net2 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=0.5
XM22 net3 net3 net2 VDD sky130_fd_pr__pfet_g5v0d10v5 l=0.5
XM23 net0 net0 net1 VSS sky130_fd_pr__nfet_g5v0d10v5 l=0.5
XM24 net1 net1 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=0.5
XM25 Vo net5 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=0.5
XM26 Vo net4 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=0.5
XM3 net12 V- net15 VDD sky130_fd_pr__pfet_g5v0d10v5 l=0.5
XM4 net14 V+ net15 VDD sky130_fd_pr__pfet_g5v0d10v5 l=0.5
Vb1 VDD net11 DC 1.5
Vb4 net6 VSS DC 1.2
.ends Compact_Amplifier_with_Separate_Bias_Summing_Branches
