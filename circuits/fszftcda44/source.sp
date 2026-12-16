
.subckt dut VDD VSS Vinp Vinn Vbias VBB2 VBB3 Vref VBB1 Voutp Voutn
C1 Voutn VSS 600p
CL Voutp VSS 600p
XM1 net2 Vbias VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=64 nf=8 m=1
XM10 net5 VBB3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM11 net8 Vref VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=64 nf=8 m=1
XM12 Voutp net6 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM13 net1 net7 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM14 net0 net6 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM15 Voutn net7 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM16 net1 net1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM17 Voutp net1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM18 Voutn net0 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM19 net0 net0 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM2 net3 Vbias VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=64 nf=8 m=1
XM3 net6 VBB1 net2 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM4 net7 VBB1 net3 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM5 net3 Vinn net8 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=4 m=1
XM6 net2 Vinp net8 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=4 m=1
XM7 net6 VBB2 net4 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM8 net7 VBB2 net5 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM9 net4 VBB3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
.ends dut
