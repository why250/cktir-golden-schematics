
.subckt dut VDD VSS PHI2 VB PHI1a PHI1a_bar vip vin Von Vop
XM1 net3 net3 VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XM10 Vop PHI1a_bar VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XM11 Von PHI1a_bar VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XM12 Vop PHI1a net0 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM13 Von PHI1a net2 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM14 net0 net3 net5 VSS sky130_fd_pr__nfet_01v8 l=0.18 w=4 nf=1 m=1
XM15 net2 net1 net5 VSS sky130_fd_pr__nfet_01v8 l=0.18 w=4 nf=1 m=1
XM16 net5 VB VSS VSS sky130_fd_pr__nfet_01v8 l=0.18 w=4 nf=1 m=1
XM17 Von Vop VDD VDD sky130_fd_pr__pfet_01v8 l=0.18 w=4 nf=1 m=1
XM18 Vop Von VDD VDD sky130_fd_pr__pfet_01v8 l=0.18 w=4 nf=1 m=1
XM19 Von Vop net6 VSS sky130_fd_pr__nfet_01v8 l=0.18 w=2 nf=1 m=1
XM2 net3 net1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XM20 Vop Von net6 VSS sky130_fd_pr__nfet_01v8 l=0.18 w=2 nf=1 m=1
XM21 net6 PHI1a_bar VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XM22 net6 PHI1a_bar VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM3 net1 net3 VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XM4 net1 net1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XM5 net3 vip net4 VSS sky130_fd_pr__nfet_01v8 l=0.18 w=4 nf=1 m=1
XM6 net1 vin net4 VSS sky130_fd_pr__nfet_01v8 l=0.18 w=4 nf=1 m=1
XM7 net3 PHI2 vip VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM8 net1 PHI2 vin VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM9 net4 VB VSS VSS sky130_fd_pr__nfet_01v8 l=0.18 w=4 nf=1 m=1
.ends dut
