
.subckt dut VDD VSS W VB Z ZC N P VB2
XM1 net1 net1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM10 net6 W net5 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM11 net7 VB2 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM12 net7 net6 W VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM13 net9 net11 W VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM14 net9 net9 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM15 N VB2 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM16 N net9 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM17 net10 VB2 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM18 net0 net0 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM19 net0 net9 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM2 net1 Z net5 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM20 net10 net10 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM21 P net0 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM22 P net10 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM23 net12 net13 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM24 net12 net12 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM25 net13 net13 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM26 net13 N net2 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM27 net4 net4 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM28 net4 P net2 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM29 net2 VB VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM3 net5 net9 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM30 Z net4 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM31 Z net12 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM32 ZC net4 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM33 ZC net12 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM4 net8 VB2 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM5 net3 Z net8 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM6 net11 W net8 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM7 net3 net3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM8 net11 net3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM9 net6 net1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
.ends dut
