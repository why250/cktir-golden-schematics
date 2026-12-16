
.subckt dut VDD VSS Vi- Vi+ VB1 Vout
I1 VDD net0 DC 16u
XM1 net0 net0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=4 nf=1 m=1
XM10 net1 VSS net3 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=8 nf=2 m=1
XM11 net5 net1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=8 nf=2 m=1
XM12 net6 VSS net5 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=8 nf=2 m=1
XM13 net10 net2 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=8 nf=2 m=1
XM14 net2 VSS net10 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=8 nf=2 m=1
XM15 net8 net2 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=8 nf=2 m=1
XM16 Vout VSS net8 VDD sky130_fd_pr__pfet_01v8 l=0.8 w=8 nf=2 m=1
XM17 net6 VDD net7 VSS sky130_fd_pr__nfet_01v8 l=0.8 w=4 nf=1 m=1
XM18 net7 net6 VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=4 nf=1 m=1
XM19 Vout VDD net9 VSS sky130_fd_pr__nfet_01v8 l=0.8 w=4 nf=1 m=1
XM2 net4 VB1 VDD Vi- sky130_fd_pr__pfet_01v8 l=0.5 w=12 nf=3 m=1
XM20 net9 net6 VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=4 nf=1 m=1
XM3 net4 VB1 VDD Vi+ sky130_fd_pr__pfet_01v8 l=0.5 w=12 nf=3 m=1
XM4 net1 VB1 VDD Vi- sky130_fd_pr__pfet_01v8 l=0.5 w=12 nf=3 m=1
XM5 net2 VB1 VDD Vi+ sky130_fd_pr__pfet_01v8 l=0.5 w=12 nf=3 m=1
XM6 net4 net0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=4 nf=1 m=1
XM7 net1 net0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=4 nf=1 m=1
XM8 net2 net0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=4 nf=1 m=1
XM9 net3 net1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=8 nf=2 m=1
.ends dut
