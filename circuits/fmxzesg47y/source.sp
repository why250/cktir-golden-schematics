
.subckt dut VSS VREF VFB VBP1 VBN2 VBP2 VBP3 VCTRL VBN1 VOUT VIN
C1 VCTRL net1 5p
C2 VOUT net14 5p
C3 VSS VOUT 100p
C4 net6 VOUT 2p
I1 VOUT VSS DC 10u
XM1 net2 VBP1 VIN VIN sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM10 net5 VBN2 net9 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM11 net4 VBN2 net8 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM12 net10 net12 VIN VIN sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM13 net11 net12 VIN VIN sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM14 net12 VBP2 net10 VIN sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM15 VCTRL VBP2 net11 VIN sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM16 net12 VBN2 net15 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM17 VCTRL VBN2 net3 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM18 net1 VCTRL VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM19 VBP3 net0 VIN VIN sky130_fd_pr__pfet_01v8 l=2 w=2 nf=1 m=1
XM2 net15 VREF net2 VIN sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM20 VBP3 VBP3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.35 w=32 nf=8 m=1
XM21 net0 VBP3 VSS VSS sky130_fd_pr__nfet_01v8 l=4 w=1 nf=1 m=1
XM22 net0 VBP3 VIN VIN sky130_fd_pr__pfet_01v8 l=2 w=2 nf=1 m=1
XM23 VSS net13 net0 VIN sky130_fd_pr__pfet_01v8 l=0.18 w=128 nf=16 m=1
XM24 VOUT net0 VIN VIN sky130_fd_pr__pfet_01v8 l=0.25 w=400 nf=40 m=1
XM25 net13 VCTRL VOUT VIN sky130_fd_pr__pfet_01v8 l=0.35 w=32 nf=8 m=1
XM26 net13 VBN1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM27 VBN1 net6 VIN VIN sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM28 VBN1 VBN1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM29 net7 net7 VIN VIN sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM3 net3 VFB net2 VIN sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM30 net7 VBN2 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM4 net4 VREF net2 VIN sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM5 net5 VFB net2 VIN sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM6 net15 net5 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM7 net9 net5 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM8 net8 net4 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM9 net3 net4 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
R1 net14 net13 1k
R2 VOUT VFB 50k
R3 VFB VSS 50k
R4 net7 net6 10k
.ends dut
