
* Ideal inverter: switches at V(VDD,VSS)/2; vt sets the step width, td the delay
.subckt inverter VDD VSS A Y params: vt=10m td=10p
BhA hA 0 V={0.5*(1+tanh((V(A,VSS)-0.5*V(VDD,VSS))/vt))}
Bf nfn VSS V={V(VDD,VSS)*(1-V(hA))}
Rd nfn ndl 1k
Cd ndl VSS {td/1000}
BY Y VSS V={V(ndl,VSS)}
.ends inverter

.subckt dut VDD VSS CLK D Q_bar
XM1 X CLK VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=8 nf=2 m=1
XM10 net5 CLKDb VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=4 nf=1 m=1
XM2 X CLK net0 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=4 nf=1 m=1
XM3 net0 D net2 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=4 nf=1 m=1
XM4 net2 CLKDb VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=4 nf=1 m=1
XM5 X D VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=8 nf=2 m=1
XM6 X CLKDb VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=8 nf=2 m=1
XM7 Q X VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=8 nf=2 m=1
XM8 Q CLK net1 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=4 nf=1 m=1
XM9 net1 X net5 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=4 nf=1 m=1
X1 VDD VSS CLK net3 inverter td=450p vt=20m
X2 VDD VSS net3 net4 inverter td=450p vt=20m
X3 VDD VSS net4 CLKDb inverter td=450p vt=20m
X4 VDD VSS Q Q_bar inverter td=50p vt=20m
.ends dut
