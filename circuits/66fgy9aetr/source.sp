
.subckt dut VDD VSS Vout biasp biasp1 biasn1 biasn Vref Rn
C1 net16 Vout 5p
C2 net18 Vout 5p
XM1 net4 net4 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=32 nf=8 m=1
XM10 net0 net0 net14 VDD sky130_fd_pr__pfet_01v8 l=0.8 w=32 nf=8 m=1
XM11 net14 net14 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=32 nf=8 m=1
XM12 net15 net13 VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM13 net16 net14 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=32 nf=8 m=1
XM14 net17 net0 net16 VDD sky130_fd_pr__pfet_01v8 l=0.8 w=32 nf=8 m=1
XM15 biasn1 net16 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=32 nf=8 m=1
XM16 net17 net12 net18 VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM17 net18 net13 VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM18 biasn1 net2 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=32 nf=8 m=1
XM19 net2 net2 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=32 nf=8 m=1
XM2 net4 net5 net19 VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM20 net2 net18 VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM21 biasn1 biasn1 biasn VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM22 biasn biasn VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM23 biasp biasp VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=32 nf=8 m=1
XM24 biasp1 biasp1 biasp VDD sky130_fd_pr__pfet_01v8 l=0.8 w=32 nf=8 m=1
XM25 biasp1 biasn1 net20 VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM26 net20 biasn VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM27 net6 net6 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=32 nf=8 m=1
XM28 net7 net6 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=32 nf=8 m=1
XM29 net6 Vout net8 VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM3 net19 net19 VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM30 net7 Vref net8 VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM31 net8 biasn VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM32 net7 net7 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=32 nf=8 m=1
XM33 net9 net7 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=32 nf=8 m=1
XM34 net1 Vout net3 VDD sky130_fd_pr__pfet_01v8 l=0.8 w=32 nf=8 m=1
XM35 Rn Vref net3 VDD sky130_fd_pr__pfet_01v8 l=0.8 w=32 nf=8 m=1
XM36 net1 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM37 Rn net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM38 Rn Rn VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM39 net9 Rn VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM4 net5 net4 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=32 nf=8 m=1
XM40 net10 biasp VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=32 nf=8 m=1
XM41 net9 biasp1 net10 VDD sky130_fd_pr__pfet_01v8 l=0.8 w=32 nf=8 m=1
XM42 net9 biasn1 net11 VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM43 net11 biasn VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM44 VDD net9 Vout VSS sky130_fd_pr__nfet_01v8 l=0.25 w=400 nf=40 m=3
XM45 Vout Rn VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM46 net3 biasp VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=32 nf=8 m=1
XM5 net5 net5 VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM6 net12 net4 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=32 nf=8 m=1
XM7 net12 net12 net13 VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM8 net13 net13 VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
XM9 net0 net12 net15 VSS sky130_fd_pr__nfet_01v8 l=0.8 w=16 nf=4 m=1
.ends dut
