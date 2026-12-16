
.subckt sample_hold VDD VSS vin clk vout
CC vout net4 0.6pF
CH vh VSS 1pF
Ibias vbp VSS DC 10uA
XM1 vh clk vin VSS sky130_fd_pr__nfet_01v8_lvt l=0.15 w=8 nf=2 m=1
XM10 net1 net0 VSS VSS sky130_fd_pr__nfet_01v8_lvt l=1 w=12 nf=2 m=1
XM11 vout net1 VSS VSS sky130_fd_pr__nfet_01v8_lvt l=1 w=72 nf=12 m=1
XM12 vout vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=72 nf=12 m=1
XM2 vh net2 vh VSS sky130_fd_pr__nfet_01v8_lvt l=0.15 w=3 nf=1 m=1
XM3 net2 clk VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=2 nf=1 m=1
XM4 net2 clk VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM5 vbp vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=8 nf=2 m=1
XM6 net3 vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=24 nf=4 m=1
XM7 net0 vout net3 VDD sky130_fd_pr__pfet_01v8_lvt l=1 w=20 nf=4 m=1
XM8 net1 vh net3 VDD sky130_fd_pr__pfet_01v8_lvt l=1 w=20 nf=4 m=1
XM9 net0 net0 VSS VSS sky130_fd_pr__nfet_01v8_lvt l=1 w=12 nf=2 m=1
RZ net4 net1 2kΩ
.ends sample_hold
