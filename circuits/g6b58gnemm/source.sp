
.subckt dut VDD VSS VBP VBN Vcp2 Vcn2 VCN VN VP VREF VOUT
C1 net2 net11 5p
C2 net2 net12 5p
C3 net5 net18 2p
C4 net2 net4 2p
C5 net19 VOUT 2p
C6 VOUT net14 2p
I1 VDD net13 DC 20u
I2 VDD net1 DC 20u
XM1 net20 net14 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM10 net17 net13 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM11 net1 VFB net17 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM12 net17 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM13 net9 net5 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=64 nf=16 m=1
XM14 net2 Vcp2 net9 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=64 nf=16 m=1
XM15 net2 Vcn2 net0 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM16 net0 net18 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM17 net6 net6 VCN VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM18 net6 net6 net18 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM19 net8 net8 VN VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM2 net14 VBP net20 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM20 net8 net8 net4 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM21 VOUT net2 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=600 nf=60 m=1
XM22 VFB VFB VOUT VOUT sky130_fd_pr__pfet_01v8 l=0.5 w=40 nf=8 m=1
XM23 net3 net3 VFB VFB sky130_fd_pr__pfet_01v8 l=0.5 w=40 nf=8 m=1
XM24 VSS VSS net3 net3 sky130_fd_pr__pfet_01v8 l=0.5 w=40 nf=8 m=1
XM25 net7 net7 VP VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM26 net7 net7 net19 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM27 net21 net19 VDD VDD sky130_fd_pr__pfet_01v8 l=4 w=0.42 nf=1 m=1
XM28 VOUT net4 VSS VSS sky130_fd_pr__nfet_01v8 l=4 w=0.42 nf=1 m=1
XM29 net21 net21 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM3 net10 net14 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM30 net2 net21 VSS VSS sky130_fd_pr__nfet_01v8 l=4 w=0.42 nf=1 m=1
XM4 net5 VBP net10 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM5 net14 VBN net16 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM6 net5 VBN net15 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM7 net16 VREF net17 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM8 net15 VFB net17 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM9 net13 VREF net17 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
R1 net11 net10 10k
R2 net12 net5 10k
.ends dut
