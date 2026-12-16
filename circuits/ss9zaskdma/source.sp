
.subckt dut VDD VSS Vi1 Vi2 VB1 Vo1 Vo2
XM1 net10 net7 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=48 nf=12 m=1
XM10 net7 net7 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=48 nf=12 m=1
XM11 net7 Vi1 net12 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=6 m=1
XM12 net8 Vi2 net12 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=6 m=1
XM13 net8 net8 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=48 nf=12 m=1
XM14 net12 VB1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=6 m=1
XM15 net11 net8 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=48 nf=12 m=1
XM16 Vo2 net3 net11 VDD sky130_fd_pr__pfet_01v8 l=1 w=48 nf=12 m=1
XM17 Vo2 net2 net6 VSS sky130_fd_pr__nfet_01v8 l=1 w=24 nf=6 m=1
XM18 net6 net9 VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=24 nf=6 m=1
XM19 net4 net13 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=24 nf=6 m=1
XM2 Vo1 net3 net10 VDD sky130_fd_pr__pfet_01v8 l=1 w=48 nf=12 m=1
XM21 net3 VB1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM22 net0 net8 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=48 nf=12 m=1
XM23 net0 net0 VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=24 nf=6 m=1
XM24 net13 net3 net4 VDD sky130_fd_pr__pfet_01v8 l=1 w=24 nf=6 m=1
XM3 Vo1 net2 net5 VSS sky130_fd_pr__nfet_01v8 l=1 w=24 nf=6 m=1
XM4 net5 net0 VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=24 nf=6 m=1
XM5 net2 net13 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=24 nf=6 m=1
XM6 net1 net14 VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=12 nf=4 m=1
XM7 net14 net2 net1 VSS sky130_fd_pr__nfet_01v8 l=1 w=12 nf=4 m=1
XM8 net9 net7 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=48 nf=12 m=1
XM9 net9 net9 VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=24 nf=6 m=1
R1 net2 net14 15k
R2 net13 net3 15k
.ends dut
