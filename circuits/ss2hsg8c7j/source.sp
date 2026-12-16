
.subckt dut VDD VSS Vb Vin1 Vin2
C2 net6 VSS 2.5n
CL net5 VSS 2.5n
ISS VDD net2 DC 40u
XM1 net5 net3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM10 net4 Vin2 net2 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM11 net3 Vb VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM12 net4 Vb VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM2 net5 net1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=32 nf=8 m=1
XM3 net6 net4 VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM4 net6 net0 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=32 nf=8 m=1
XM5 net0 net3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM6 net1 net4 VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM7 net1 net1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=32 nf=8 m=1
XM8 net0 net0 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=32 nf=8 m=1
XM9 net3 Vin1 net2 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
.ends dut
