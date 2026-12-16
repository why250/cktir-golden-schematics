
.subckt dut VDD VSS Vout1 Vout2 VB1 VB2 VB3 Vin1 Vin2
I1 net3 VSS DC 5u
XM1 net4 Vin1 net5 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=24 nf=6 m=1
XM10 net6 VB3 VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=24 nf=6 m=1
XM11 net1 VB1 net4 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=12 nf=4 m=1
XM12 net0 VB1 net7 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=12 nf=4 m=1
XM15 net1 VB2 net2 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=24 nf=6 m=1
XM16 net0 VB2 net6 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=24 nf=6 m=1
XM2 net7 Vin2 net5 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=24 nf=6 m=1
XM3 net5 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.35 w=8 nf=2 m=1
XM4 net5 net0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.35 w=8 nf=2 m=1
XM5 Vout1 net1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM6 Vout2 net0 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM7 Vout1 net3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM8 Vout2 net3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM9 net2 VB3 VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=24 nf=6 m=1
R3 net3 Vout1 200k
R4 Vout2 net3 200k
.ends dut
