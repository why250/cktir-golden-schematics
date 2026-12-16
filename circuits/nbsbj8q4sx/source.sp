
.subckt dut VDD VSS Vin+ Vb3 Vb4 Vb2 Vin- VOUT+ VOUT- Vb1
XM1 net5 Vin+ net9 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM10 net4 Vb2 net12 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM11 VOUT- net13 net5 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM12 net5 Vb4 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM13 net13 Vb3 net14 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM14 net4 Vb3 net15 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM15 net14 Vb4 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM16 net15 Vb4 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM17 net12 net10 net18 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM18 net14 net5 net16 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM19 VSS net17 net16 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM2 VSS net3 net9 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM20 net1 net8 net16 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM21 VDD net19 net18 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM22 net20 net2 net18 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM23 net20 Vb1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=36 nf=8 m=1
XM24 net0 Vb2 net20 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM25 net6 Vb2 net21 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM26 net21 Vb1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM27 net2 Vb1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM28 VOUT+ net0 net2 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM29 net0 Vb3 net7 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM3 net9 Vb1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=64 nf=16 m=1
XM30 net6 Vb3 net1 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM31 VOUT+ net6 net8 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM32 net18 Vb4 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM33 net7 Vb4 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM34 net1 Vb4 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM35 net8 Vb4 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM4 net10 Vb1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM44 net8 Vin- net9 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM45 VSS net3 net9 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM5 net11 Vb1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM6 net12 Vb1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=36 nf=8 m=1
XM7 net16 Vb1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM8 VOUT- net4 net10 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM9 net13 Vb2 net11 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
V1 net17 VSS DC 0.45
V2 VDD net19 DC 0.45
V3 net3 VSS DC 0.90
.ends dut
