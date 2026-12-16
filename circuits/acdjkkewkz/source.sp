
* Ideal inverter: switches at V(VDD,VSS)/2; vt sets the step width, td the delay
.subckt inverter VDD VSS A Y params: vt=10m td=10p
BhA hA 0 V={0.5*(1+tanh((V(A,VSS)-0.5*V(VDD,VSS))/vt))}
Bf nfn VSS V={V(VDD,VSS)*(1-V(hA))}
Rd nfn ndl 1k
Cd ndl VSS {td/1000}
BY Y VSS V={V(ndl,VSS)}
.ends inverter

.subckt dut VDD VSS Vin CLKS CLKSB
Cboot net5 net3 1p
Cs net1 VSS 1p
XM2 net5 net2 VDD net5 sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XM4 net2 net0 net5 net5 sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XM4A net0 net2 net3 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM4B net0 CLKS VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XM4C net0 CLKS net3 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM8 net3 CLKSB VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XMaux net2 VDD net4 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XMmain net1 net2 Vin VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XMRSTG net4 CLKSB VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XMsin net3 net2 Vin VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
X1 VDD VSS CLKS CLKSB inverter td=10p vt=10m
.ends dut
