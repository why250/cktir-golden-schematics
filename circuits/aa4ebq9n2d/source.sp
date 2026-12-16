
.subckt dut VDD VSS Vinp Vinn EN ENB Voutp Voutn
XM1 net6 Vinp net0 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=16 nf=4 m=1
XM10 net4 net10 VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=32 nf=8 m=1
XM11 net7 Vinn net1 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=16 nf=4 m=1
XM12 net9 Vinp net1 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=16 nf=4 m=1
XM13 net1 net7 VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=16 nf=4 m=1
XM14 net3 EN net7 VSS sky130_fd_pr__nfet_01v8 l=0.18 w=16 nf=4 m=1
XM15 Voutn EN net9 VSS sky130_fd_pr__nfet_01v8 l=0.18 w=16 nf=4 m=1
XM16 net3 ENB net11 VDD sky130_fd_pr__pfet_01v8 l=0.18 w=32 nf=8 m=1
XM17 Voutn ENB net13 VDD sky130_fd_pr__pfet_01v8 l=0.18 w=32 nf=8 m=1
XM18 net11 Vinn net5 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=32 nf=8 m=1
XM19 net13 Vinp net5 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=32 nf=8 m=1
XM2 net8 Vinn net0 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=16 nf=4 m=1
XM20 net5 net11 VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=32 nf=8 m=1
XM3 net0 net6 VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=16 nf=4 m=1
XM4 net2 EN net6 VSS sky130_fd_pr__nfet_01v8 l=0.18 w=16 nf=4 m=1
XM5 Voutp EN net8 VSS sky130_fd_pr__nfet_01v8 l=0.18 w=16 nf=4 m=1
XM6 net2 ENB net10 VDD sky130_fd_pr__pfet_01v8 l=0.18 w=32 nf=8 m=1
XM7 Voutp ENB net12 VDD sky130_fd_pr__pfet_01v8 l=0.18 w=32 nf=8 m=1
XM8 net10 Vinp net4 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=32 nf=8 m=1
XM9 net12 Vinn net4 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=32 nf=8 m=1
.ends dut
