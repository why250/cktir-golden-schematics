
.subckt dut VDD VSS Vinp Vinn Iref Vout
C1 net1 VSS 1.1p
C2 net0 VSS 1.1p
XA2 net0 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=4 nf=1 m=1
XA3 Vout net0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=6 m=1
XBP Vbp Iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=8 nf=2 m=1
XDF net5 net5 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=8 nf=2 m=1
XFMA net4 net4 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=64 nf=16 m=1
XFMB Vout net4 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=64 nf=16 m=1
XFN Vout Vinn net3 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=64 nf=16 m=1
XFP net4 Vinp net3 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=64 nf=16 m=1
XGF2N net5 Vinn net7 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XGF2P net0 Vinp net7 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XI1N net1 Vinn net6 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XI1P net2 Vinp net6 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XL2 net0 Vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=12 nf=3 m=1
XL3 Vout Vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=32 nf=8 m=1
XM1A net2 net2 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=8 nf=2 m=1
XM1B net1 net2 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=8 nf=2 m=1
XPDB Vbp Vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=16 nf=4 m=1
XREF Iref Iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=20 nf=5 m=1
XTAIL net6 Iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=3 nf=1 m=1
XTF2 net7 Iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=8 nf=2 m=1
XTFF net3 Iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=72 nf=18 m=1
.ends dut
