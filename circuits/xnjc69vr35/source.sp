
.subckt dut VDD VSS VBN Vinp Vinn Voutp Voutn
XM1 Voutp Vinp net0 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=8 nf=2 m=1
XM2 Voutn Vinn net1 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=8 nf=2 m=1
XM3 net1 VBN VSS VSS sky130_fd_pr__nfet_01v8 l=0.35 w=8 nf=2 m=1
XM4 net0 VBN VSS VSS sky130_fd_pr__nfet_01v8 l=0.35 w=8 nf=2 m=1
XM5 Voutn Voutp VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=4 nf=1 m=1
XM6 Voutp Voutn VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=4 nf=1 m=1
XM7 Voutp Voutp VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=4 nf=1 m=1
XM8 Voutn Voutn VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=4 nf=1 m=1
.ends dut
