
.subckt dut VDD VSS W Y- Y+ X VB Z+ Z-
I1 VDD net17 DC 40u
I2 net21 VSS DC 40u
XM1 net17 net17 W VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM10 net13 net21 Y+ VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM11 net14 net14 net15 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM12 net13 net14 net0 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM13 net15 net0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM14 net0 net0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM15 net13 net21 net2 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM16 net12 net17 net2 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM17 net10 net8 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM18 net8 net8 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM19 net12 net12 net10 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM2 net21 net21 W VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM20 X net12 net8 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM21 net18 net19 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM22 net19 net19 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM23 net13 net13 net16 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM24 X net13 net1 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM25 net16 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM26 net1 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM27 net18 X net20 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM28 net19 Z+ net20 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM29 Z+ net18 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM3 net14 net21 Y- VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM30 net20 VB VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM31 Z+ VB VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM32 net3 X VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM33 VSS VSS net3 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM34 net5 net4 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM35 net4 net4 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM36 net5 net3 net6 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM37 net4 Z- net6 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM38 net6 VB VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM39 Z- net5 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM4 net11 net17 Y- VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM40 Z- VB VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM5 net9 net7 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM6 net7 net7 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM7 net11 net11 net9 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM8 net12 net11 net7 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM9 net12 net17 Y+ VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
.ends dut
