
.subckt cascaded_small_gain_stage_error_amplifier VDD VSS INP INN OUT
IB VDD net3 DC 1u
XM1 net3 net3 VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=4 nf=1 m=1
XM10 net1 net3 VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=12 nf=1 m=1
XM11 net1 net0 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=20 nf=1 m=1
XM12 net1 net1 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=10 nf=1 m=1
XM13 net2 net3 VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=12 nf=1 m=1
XM14 net2 net1 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=20 nf=1 m=1
XM15 net2 net2 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=10 nf=1 m=1
XM16 OUT net3 VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=16 nf=1 m=1
XM17 OUT net2 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=40 nf=1 m=1
XM2 net6 net3 VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=8 nf=1 m=1
XM3 net4 INP net6 VSS sky130_fd_pr__nfet_01v8 l=1 w=4 nf=1 m=1
XM4 net5 INN net6 VSS sky130_fd_pr__nfet_01v8 l=1 w=4 nf=1 m=1
XM5 net4 net4 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=10 nf=1 m=1
XM6 net5 net4 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=10 nf=1 m=1
XM7 net0 net3 VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=8 nf=1 m=1
XM8 net0 net5 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=10 nf=1 m=1
XM9 net0 net0 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=10 nf=1 m=1
.ends cascaded_small_gain_stage_error_amplifier
