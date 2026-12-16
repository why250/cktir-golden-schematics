
.subckt dut VDD VSS VB1 VB2 POS VB3 VB4 NEG VB5 VB6 Vout
C1 net2 Vout 2p
C2 net3 net14 2p
I1 VDD net21 DC 20u
I2 net19 VSS DC 20u
I3 VDD net22 DC 20u
I4 net0 VSS DC 10u
I5 VDD net15 DC 10u
I6 net20 VSS DC 20u
XM1 net7 VB1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM10 VQ POS net1 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM11 net19 VB3 net4 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM12 net4 VB4 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM13 Vy net20 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM14 Vx net20 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM15 net20 VB5 Vy VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM16 net9 Vy Vx VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM17 VDD Vx Vy VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM18 net12 VB5 Vx VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM19 net14 VB6 VQ VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM2 net1 VB2 net7 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM20 net22 VB6 VP VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM21 VSS VQ VP VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM22 net23 VP VQ VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM23 VQ net22 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM24 VP net22 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM25 net9 net9 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM26 net11 net9 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM27 net23 net23 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM28 net10 net23 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM29 net11 net11 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM3 VP NEG net1 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM30 net10 net10 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM31 net12 net10 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM32 net14 net11 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM33 net12 net15 net13 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM34 net13 net15 net14 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM35 net6 net0 net12 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM36 net14 net0 net6 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM37 net16 net16 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM38 net17 net0 net16 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM39 net0 net0 net17 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM4 Vy NEG net19 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM40 net15 net15 net18 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM41 net18 net15 net5 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM42 net5 net5 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM43 Vout net12 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=48 nf=12 m=1
XM44 Vout net14 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=6 m=1
XM5 net8 net8 net1 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM6 net8 net8 net19 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM7 net21 net8 net19 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM8 net19 net21 net1 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM9 Vx POS net19 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
R1 net12 net2 2k
R2 Vout net3 2k
.ends dut
