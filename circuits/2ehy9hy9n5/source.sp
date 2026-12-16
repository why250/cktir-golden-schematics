
.subckt dut VDD VSS a b c d e IN OUT
XM1 Vg a VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=1 nf=1 m=1
XM10 net1 IN net0 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=4 nf=1 m=1
XM11 net2 net1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=4 nf=1 m=1
XM12 net2 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=1 m=1
XM13 net3 net2 VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=4 nf=1 m=1
XM14 net3 net2 VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=1 m=1
XM15 OUT net3 VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=4 nf=1 m=1
XM16 OUT net3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=1 m=1
XM2 Vg b VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=2 nf=1 m=1
XM3 Vg c VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=4 nf=1 m=1
XM4 Vg d VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=8 nf=2 m=1
XM5 Vg e VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM6 Vg VSS VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=0.5 nf=1 m=1
XM7 Vg Vg VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM8 net0 Vg VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=4 nf=1 m=1
XM9 net1 IN VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=2 nf=1 m=1
.ends dut
