
.subckt dut VDD VSS VB1 VB2 VB3 Vout Vin1 Vin2
I1 net3 VSS DC 40u
I2 VDD net2 DC 40u
XM1 net4 Vin1 net2 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM10 net5 VB3 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM11 net1 Vin1 net3 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM12 net5 Vin2 net3 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM2 net6 Vin2 net2 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM3 net0 VB1 net4 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM4 Vout VB1 net6 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM5 net4 net0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM6 net6 net0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM7 net0 VB2 net1 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM8 Vout VB2 net5 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM9 net1 VB3 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
.ends dut
