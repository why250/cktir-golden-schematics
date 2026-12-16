
.subckt dut VDD VSS VB2 Vinp Vinn VB1 VB6 VB8 VB5 VB4 VB3 Voutn Voutp VB7
C1 Voutn Voutp1 12p
C2 Voutn1 Voutp 12p
C3 Voutn VSS 1p
C4 VSS Voutp 1p
XM1 net3 VB5 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM10 Voutn VB7 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM11 Voutp VB7 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM14 net2 VB6 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=32 nf=4 m=1
XM15 Voutp1 VB3 net5 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM16 Voutn1 VB3 net6 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM2 net4 VB5 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM3 net6 VB4 net3 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM4 net5 VB4 net4 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM5 Vinp2 VB8 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM6 Vinn2 VB8 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM7 net7 Vinp net1 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=32 nf=8 m=1
XM8 net0 Vinn net1 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=32 nf=8 m=1
XM9 net1 VB1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=32 nf=4 m=1
XQ1 Voutn1 VB2 net7 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ2 Voutp1 VB2 net0 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ3 VDD Voutp1 Vinp2 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ4 Voutn Vinp2 net2 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ5 Voutp Vinn2 net2 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ6 VDD Voutn1 Vinn2 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
.ends dut
