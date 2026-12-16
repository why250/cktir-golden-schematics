
* Ideal inverter: switches at V(VDD,VSS)/2; vt sets the step width, td the delay
.subckt inverter VDD VSS A Y params: vt=10m td=10p
BhA hA 0 V={0.5*(1+tanh((V(A,VSS)-0.5*V(VDD,VSS))/vt))}
Bf nfn VSS V={V(VDD,VSS)*(1-V(hA))}
Rd nfn ndl 1k
Cd ndl VSS {td/1000}
BY Y VSS V={V(ndl,VSS)}
.ends inverter

.subckt dut VDD VSS Vin phi0 phi1 Vb STOP
.model ideal_switch SW(RON=1 ROFF=1e12 VT=0.5 VH=0)
C1 Vcap VSS 1p
XM1 net2 Vb VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
S1 Vin Vcap phi0 VSS ideal_switch
S2 Vcap net2 phi1 VSS ideal_switch
S3 net2 VDD phi0 VSS ideal_switch
X1 VDD VSS net2 net0 inverter td=10p vt=10m
X2 VDD VSS net0 net1 inverter td=10p vt=10m
X3 VDD VSS net1 STOP inverter td=10p vt=10m
.ends dut
