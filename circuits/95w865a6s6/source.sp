
* Ideal inverter: switches at V(VDD,VSS)/2; vt sets the step width, td the delay
.subckt inverter VDD VSS A Y params: vt=10m td=10p
BhA hA 0 V={0.5*(1+tanh((V(A,VSS)-0.5*V(VDD,VSS))/vt))}
Bf nfn VSS V={V(VDD,VSS)*(1-V(hA))}
Rd nfn ndl 1k
Cd ndl VSS {td/1000}
BY Y VSS V={V(ndl,VSS)}
.ends inverter

.subckt dut VDD VSS Vo vHPF Ibias
C1 net1 Vo 1p
C2 net4 net1 1p
C3 VSS net2 1p
XM1 net5 net5 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=8 nf=2 m=1
XM2 vHPF net5 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=8 nf=2 m=1
XM3 net5 net4 net3 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM4 vHPF vHPF net3 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM5 net3 Ibias VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM6 net0 Ibias VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
R1 vHPF net1 1Meg
R2 net2 net4 1Meg
R3 Ibias net0 1k
X1 VDD VSS net2 net2 inverter td=10p vt=10m
.ends dut
