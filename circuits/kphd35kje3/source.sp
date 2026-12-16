
.subckt dut VDD VSS Vinp Vinn Voutp Voutn
ISS net1 VSS DC 100u
XM1 net2 Vinp net1 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM2 net3 Vinn net1 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM3 net2 net0 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM4 net3 net0 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM5 Voutp net2 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM6 Voutn net3 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM7 Voutp net4 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM8 Voutn net4 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
R1 net2 net0 100k
R2 net0 net3 100k
R3 net4 Voutp 100k
R4 Voutn net4 100k
.ends dut
