
.subckt dut VDD VSS Vinp Vinn Voutp Voutn
I1 VBB1 VSS DC 20u
I2 Vbias VSS DC 20u
I3 VDD net12 DC 20u
I4 net1 VSS DC 20u
XM1 net5 Vbias VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=400 nf=1 m=1
XM10 net0 Vinn net10 VDD sky130_fd_pr__pfet_01v8 l=0.34 w=560 nf=1 m=1
XM11 net7 Vinp net14 VSS sky130_fd_pr__nfet_01v8 l=0.4 w=150 nf=1 m=1
XM12 net5 Vinn net14 VSS sky130_fd_pr__nfet_01v8 l=0.4 w=150 nf=1 m=1
XM13 net14 net12 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=48 nf=1 m=1
XM14 net10 net1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=180 nf=1 m=1
XM15 VBB2 Vbias VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=22.5 nf=1 m=1
XM16 VBB2 VBB2 net8 VSS sky130_fd_pr__nfet_01v8 l=1 w=5 nf=1 m=1
XM17 net8 VBB2 VSS VSS sky130_fd_pr__nfet_01v8 l=0.7 w=0.5 nf=1 m=1
XM18 VBB1 VBB1 net9 VDD sky130_fd_pr__pfet_01v8 l=1 w=9 nf=1 m=1
XM19 net9 VBB1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=0.8 nf=1 m=1
XM2 net7 Vbias VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=400 nf=1 m=1
XM20 net11 Vbias VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=15 nf=1 m=1
XM21 Vbias VBB1 net11 VDD sky130_fd_pr__pfet_01v8 l=1 w=9 nf=1 m=1
XM22 net12 net12 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=4 nf=1 m=1
XM23 net13 net1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=12 nf=1 m=1
XM24 net1 net1 net13 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=120 nf=1 m=1
XM25 net2 Voutp VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=45 nf=1 m=1
XM26 net2 Voutn VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=45 nf=1 m=1
XM27 net6 net6 net3 VSS sky130_fd_pr__nfet_01v8 l=1 w=10 nf=1 m=1
XM28 net6 Vbias VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=22.5 nf=1 m=1
XM29 net3 net6 VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=3 nf=1 m=1
XM3 Voutp VBB1 net5 VDD sky130_fd_pr__pfet_01v8 l=0.8 w=280 nf=1 m=1
XM4 Voutn VBB1 net7 VDD sky130_fd_pr__pfet_01v8 l=0.8 w=280 nf=1 m=1
XM5 Voutp VBB2 net0 VSS sky130_fd_pr__nfet_01v8 l=1 w=160 nf=1 m=1
XM6 Voutn VBB2 net4 VSS sky130_fd_pr__nfet_01v8 l=1 w=160 nf=1 m=1
XM7 net0 net6 net2 VSS sky130_fd_pr__nfet_01v8 l=1 w=200 nf=1 m=1
XM8 net4 net6 net2 VSS sky130_fd_pr__nfet_01v8 l=1 w=200 nf=1 m=1
XM9 net4 Vinp net10 VDD sky130_fd_pr__pfet_01v8 l=0.34 w=560 nf=1 m=1
.ends dut
