
.subckt dut VSS Vref VB2 Vin VB1 Vout
C1 Vout net0 2p
C2 net8 net3 2p
C3 net11 Vout 2p
I1 VSS VB1 DC 20u
XM1 net1 net2 Vin Vin sky130_fd_pr__pfet_01v8 l=0.5 w=8 nf=2 m=1
XM10 net4 net7 net5 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM11 net6 VB1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM12 net5 VB1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM13 net7 VB1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM14 Vin Vout net7 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM15 VB1 VB1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM16 net0 net0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM17 net8 net0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM18 net8 net1 Vin Vin sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM19 net8 net9 Vin Vin sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM2 net1 net1 Vin Vin sky130_fd_pr__pfet_01v8 l=0.5 w=8 nf=2 m=1
XM20 Vin net8 Vout VSS sky130_fd_pr__nfet_01v8 l=0.18 w=200 nf=40 m=1
XM21 net9 net10 Vin Vin sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM22 net9 net10 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM23 net10 net11 Vin Vin sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM24 net10 Vout net12 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM25 net11 net11 Vin Vin sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM26 net11 Vref net12 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM27 net12 VB1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM3 net2 net1 Vin Vin sky130_fd_pr__pfet_01v8 l=0.5 w=8 nf=2 m=1
XM4 net2 net2 Vin Vin sky130_fd_pr__pfet_01v8 l=0.5 w=8 nf=2 m=1
XM5 net0 net2 Vin Vin sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM6 net1 VB2 net3 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM7 net2 VB2 net4 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM8 Vin Vref net6 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM9 net3 net6 net5 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
.ends dut
