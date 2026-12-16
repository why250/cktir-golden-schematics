
* Ideal inverter: switches at V(VDD,VSS)/2; vt sets the step width, td the delay
.subckt inverter VDD VSS A Y params: vt=10m td=10p
BhA hA 0 V={0.5*(1+tanh((V(A,VSS)-0.5*V(VDD,VSS))/vt))}
Bf nfn VSS V={V(VDD,VSS)*(1-V(hA))}
Rd nfn ndl 1k
Cd ndl VSS {td/1000}
BY Y VSS V={V(ndl,VSS)}
.ends inverter

.subckt dut VDD VSS
X1 VDD VSS net4 net0 inverter
X2 VDD VSS net0 net1 inverter
X3 VDD VSS net1 net2 inverter
X4 VDD VSS net2 net3 inverter
X5 VDD VSS net3 net4 inverter
.ends dut
