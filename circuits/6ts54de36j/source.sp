
.subckt dut VDD VSS VB Vin2 Vin1 VB1 VB2 Vlinear VB3
C1 net0 net2 100f
C2 net4 net0 100f
C3 net5 net6 100f
C4 net7 net3 100f
I1 VDD net8 DC 20u
I2 VDD net14 DC 20u
I3 net15 VSS DC 20u
XM1 net11 net11 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM10 net1 Vin1 net10 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM11 net1 VB3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM12 net9 VB3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM13 net7 net11 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM14 net6 VB3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM15 net0 VB3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM16 net12 net7 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=48 nf=12 m=1
XM17 net12 net12 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM18 net13 VB1 net8 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM19 net8 VB2 net13 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM2 net10 VB VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=64 nf=16 m=1
XM20 net13 net12 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=48 nf=12 m=1
XM21 VSS net13 net14 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM22 VDD net8 net15 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM23 Vlinear net15 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=4 nf=1 m=1
XM24 Vlinear net14 VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=2 nf=1 m=1
XM3 net6 Vin2 net10 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM4 net0 Vin1 net10 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM5 net11 net6 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=32 nf=8 m=1
XM6 net6 net6 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM7 net7 net0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=32 nf=8 m=1
XM8 net0 net0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM9 net9 Vin2 net10 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
R1 net2 net11 1k
R2 net7 net4 1k
R3 net11 net5 1k
R4 net3 net6 1k
.ends dut
