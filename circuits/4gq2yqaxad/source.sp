
.subckt dut VDDL VDD VSS IN INb OUT
XM1 INb IN VDDL VDDL sky130_fd_pr__pfet_01v8 l=0.15 w=2 nf=1 m=1
XM10 net1 NH VNLL VDD sky130_fd_pr__pfet_01v8 l=0.5 w=1 nf=1 m=1
XM11 NL INb net1 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=1 nf=1 m=1
XM12 NL INb VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=6 nf=2 m=1
XM13 net2 NH VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=4 nf=1 m=1
XM14 OUT NH net2 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=4 nf=1 m=1
XM15 OUT NH VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=1 m=1
XM2 INb IN VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM3 VNHH VNHH VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=1 nf=1 m=1
XM4 VNHH NH VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=1 nf=1 m=1
XM5 VNLL NL VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=1 nf=1 m=1
XM6 VNLL VNLL VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=1 nf=1 m=1
XM7 net0 NL VNHH VDD sky130_fd_pr__pfet_01v8 l=0.5 w=1 nf=1 m=1
XM8 NH IN net0 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=1 nf=1 m=1
XM9 NH IN VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=6 nf=2 m=1
.ends dut
