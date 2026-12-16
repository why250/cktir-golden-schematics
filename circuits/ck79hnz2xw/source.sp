
.subckt dut VDD VSS Vout- Vout+ biasp biasp1 biasn1 biasn
C1 net3 Vout- 2p
C2 net10 Vout+ 2p
XM1 net1 net1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=2 nf=1 m=1
XM10 net0 net0 net7 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM11 net7 net7 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM12 net8 net6 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM13 net3 net7 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=48 nf=8 m=1
XM14 net9 net0 net3 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=48 nf=8 m=1
XM15 biasn1 net3 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=64 nf=8 m=1
XM16 net9 net5 net10 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM17 net10 net6 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM18 biasn1 net2 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=64 nf=8 m=1
XM19 net2 net2 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM2 net1 net4 net11 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM20 net2 net10 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM21 biasn1 biasn1 biasn VSS sky130_fd_pr__nfet_01v8 l=4 w=0.5 nf=1 m=1
XM22 biasn biasn VSS VSS sky130_fd_pr__nfet_01v8 l=4 w=0.5 nf=1 m=1
XM23 biasp biasp VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM24 biasp1 biasp1 biasp VDD sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM25 biasp1 biasn1 net12 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM26 net12 biasn VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM3 net11 net11 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM4 net4 net1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=4 m=1
XM5 net4 net4 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM6 net5 net1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=4 m=1
XM7 net5 net5 net6 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM8 net6 net6 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM9 net0 net5 net8 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
.ends dut
