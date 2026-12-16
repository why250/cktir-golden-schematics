
.subckt Multipath_Miller_Zero_Cancellation_CMOS_Amplifier VDD Vss GND Vin- Vin+ out
CL out GND 1p
Cm out net4 2.5p
I1 net16 Vss DC 10u
I2 net15 Vss DC 10u
XM10 net0 Vin- net17 VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=1
XM11 net1 Vin- net17 VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=1
XM20 net2 Vin+ net17 VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=1
XM21 net3 Vin+ net17 VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=1
XM30 net0 net14 Vss Vss sky130_fd_pr__nfet_01v8 l=2 w=50 nf=1 m=1
XM31 net3 net14 Vss Vss sky130_fd_pr__nfet_01v8 l=2 w=50 nf=1 m=1
XM35 net14 net13 net0 Vss sky130_fd_pr__nfet_01v8 l=2 w=50 nf=1 m=1
XM40 net2 net12 Vss Vss sky130_fd_pr__nfet_01v8 l=2 w=50 nf=1 m=1
XM41 net1 net12 Vss Vss sky130_fd_pr__nfet_01v8 l=2 w=50 nf=1 m=1
XM45 net12 net13 net2 Vss sky130_fd_pr__nfet_01v8 l=2 w=50 nf=1 m=1
XM50 out net13 net1 Vss sky130_fd_pr__nfet_01v8 l=2 w=50 nf=1 m=1
XM51 net4 net13 net3 Vss sky130_fd_pr__nfet_01v8 l=2 w=50 nf=1 m=1
XM55 net13 net13 Vss Vss sky130_fd_pr__nfet_01v8 l=4 w=4 nf=1 m=1
XM60 out net4 Vss Vss sky130_fd_pr__nfet_01v8 l=2 w=50 nf=1 m=2
XM70 net15 net15 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=4 nf=1 m=1
XM71 net16 net15 net5 VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=1
XM72 net13 net15 net6 VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=1
XM73 net4 net15 net7 VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=2
XM74 out net15 net8 VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=2
XM75 net12 net15 net9 VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=2
XM76 net14 net15 net10 VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=2
XM77 net17 net15 net11 VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=4
XM81 net5 net16 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=1
XM82 net6 net16 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=1
XM83 net7 net16 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=2
XM84 net8 net16 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=2
XM85 net9 net16 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=2
XM86 net10 net16 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=2
XM87 net11 net16 VDD VDD sky130_fd_pr__pfet_01v8 l=2 w=50 nf=1 m=4
RL VDD out 10k
.ends Multipath_Miller_Zero_Cancellation_CMOS_Amplifier
