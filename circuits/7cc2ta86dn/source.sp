
.subckt dut VDD VSS Vb2 Vb3 Vb1 VREF Vinp Vin Vout1 Vout2
I1 VDD net11 DC 40u
XM1 net8 Vout2 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=6 nf=2 m=1
XM10 net10 net6 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM11 net7 Vinp net9 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=48 nf=12 m=1
XM12 net10 Vin net9 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=48 nf=12 m=1
XM13 net9 net11 net8 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM14 net0 net11 net5 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM15 net6 net6 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=12 nf=4 m=1
XM16 net5 VREF VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM17 net11 net11 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM18 net6 Vin net0 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=48 nf=12 m=1
XM19 net6 Vinp net0 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=48 nf=12 m=1
XM2 net8 Vout1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=6 nf=2 m=1
XM3 Vout1 Vb2 net3 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM4 Vout2 Vb2 net2 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM5 net3 Vb1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM6 net2 Vb1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM7 Vout1 Vb3 net7 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM8 Vout2 Vb3 net10 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM9 net7 net6 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
.ends dut
