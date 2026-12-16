
.subckt dut VDD VSS Vcp Vbp Vi Vcn Vo
XM1 net2 Vi Vo VSS sky130_fd_pr__nfet_01v8 l=0.18 w=32 nf=8 m=1
XM2 Vo Vcn net1 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM3 net1 net0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM4 net0 Vcn net3 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM5 net3 net0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM6 net0 Vcp net2 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM7 net2 Vbp VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
.ends dut
