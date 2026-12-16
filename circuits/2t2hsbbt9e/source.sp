
.subckt dut VDD VSS Vin+ Vin- Vb3 Vb4 VOUT+ VOUT- Vb2 Vb1
XM1 net14 Vin+ net11 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM10 net5 Vb2 net16 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM11 VOUT- net17 net14 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM12 net14 net3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=48 nf=12 m=1
XM13 net17 Vb3 net18 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM14 net5 Vb3 net19 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM15 net18 Vb4 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM16 net19 Vb4 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM17 net16 net13 net22 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM18 net18 net14 net20 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM19 VSS net21 net20 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM2 net8 Vin- net11 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM20 net2 net8 net20 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM21 VDD net23 net22 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM22 net24 net4 net22 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM23 net24 Vb1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=36 nf=8 m=1
XM24 net1 Vb2 net24 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM25 net6 Vb2 net25 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM26 net25 Vb1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM27 net4 Vb1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM28 VOUT+ net1 net4 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM29 net1 Vb3 net7 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM3 net11 Vb1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=64 nf=16 m=1
XM30 net6 Vb3 net2 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM31 VOUT+ net6 net8 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM32 net22 Vb4 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM33 net7 Vb4 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM34 net2 Vb4 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM35 net8 net3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=48 nf=12 m=1
XM36 net3 net3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM37 net0 VOUT- net9 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM38 net3 net12 net9 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM39 net9 Vb1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=48 nf=12 m=1
XM4 net13 Vb1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM40 net3 net12 net10 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM41 net0 VOUT+ net10 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM42 net10 Vb1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=48 nf=12 m=1
XM43 net0 net0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM5 net15 Vb1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM6 net16 Vb1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=36 nf=8 m=1
XM7 net20 Vb1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM8 VOUT- net5 net13 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM9 net17 Vb2 net15 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
V1 net21 VSS DC 0.45
V2 VDD net23 DC 0.45
Vcm net12 VSS DC 0.90
.ends dut
