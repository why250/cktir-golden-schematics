
.subckt dut VDD VSS Vb2 Vb3 Vb1 Vin Vinn VREF Vout1 Vout2
I1 VDD net10 DC 40u
XM1 net7 Vout2 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=6 nf=2 m=1
XM10 net9 net5 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM11 net6 Vin net8 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=48 nf=12 m=1
XM12 net9 Vinn net8 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=48 nf=12 m=1
XM13 net8 net10 net7 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM14 net5 net10 net4 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM15 net5 net5 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=12 nf=4 m=1
XM16 net4 VREF VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM17 net10 net10 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM2 net7 Vout1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=6 nf=2 m=1
XM3 Vout1 Vb2 net2 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM4 Vout2 Vb2 net1 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM5 net2 Vb1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM6 net1 Vb1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM7 Vout1 Vb3 net6 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM8 Vout2 Vb3 net9 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM9 net6 net5 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
.ends dut
