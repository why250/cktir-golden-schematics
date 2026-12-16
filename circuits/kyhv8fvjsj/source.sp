
.subckt dut VDD VSS VREF Vmd Vin+ Vin- VB1 VB2 VB3 VB4 VB5
C1 Vamp net3 15p
C2 Vamp net13 15p
I1 VDD net0 DC 20u
I2 net14 VSS DC 20u
XM1 net7 VB4 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM10 net8 VB3 net3 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM11 net10 VB5 net12 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM12 net9 VB5 net13 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM13 net0 net0 net11 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM14 net8 net0 net9 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM15 net9 net14 net8 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM16 net11 net11 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM17 net12 VB1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=6 m=1
XM18 net13 VB1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=6 m=1
XM19 net2 net2 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM2 net13 Vin+ net7 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM20 net14 net14 net2 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM21 Vamp net8 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=48 nf=12 m=1
XM22 Vamp net9 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=6 m=1
XM23 net4 Vamp net6 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM24 net4 net4 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM25 net5 net4 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM26 net5 VREF net6 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM27 net6 VB2 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM28 Vmd VB2 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM29 Vmd net5 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM3 net12 Vin- net7 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM4 net3 Vin+ net15 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM5 net1 Vin- net15 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM6 net15 VB1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM7 net1 VB4 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=48 nf=12 m=1
XM8 net3 VB4 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=48 nf=12 m=1
XM9 net10 VB3 net1 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
.ends dut
