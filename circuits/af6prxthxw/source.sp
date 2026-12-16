
.subckt icm_opamp_vdd_vss VDD VSS VIP VIN VOUT params: gain=1e6
Blin nlin 0 V={gain*(V(VIP)-V(VIN))}
Bcore VOUT 0 V={0.5*(V(VDD)+(0.5*(V(VSS)+V(nlin)+sqrt((V(nlin)-V(VSS))*(V(nlin)-V(VSS))+(1e-4*(V(VDD)-V(VSS)))*(1e-4*(V(VDD)-V(VSS)))+1e-12)))-sqrt((V(VDD)-(0.5*(V(VSS)+V(nlin)+sqrt((V(nlin)-V(VSS))*(V(nlin)-V(VSS))+(1e-4*(V(VDD)-V(VSS)))*(1e-4*(V(VDD)-V(VSS)))+1e-12))))*(V(VDD)-(0.5*(V(VSS)+V(nlin)+sqrt((V(nlin)-V(VSS))*(V(nlin)-V(VSS))+(1e-4*(V(VDD)-V(VSS)))*(1e-4*(V(VDD)-V(VSS)))+1e-12))))+(1e-4*(V(VDD)-V(VSS)))*(1e-4*(V(VDD)-V(VSS)))+1e-12))}
.ends icm_opamp_vdd_vss

.subckt dut VDD VSS Voutp
C1 net3 VSS 1p
XM1 X net16 net6 VDD sky130_fd_pr__pfet_01v8 l=0.8 w=24 nf=6 m=1
XM10 net12 net16 net10 VDD sky130_fd_pr__pfet_01v8 l=0.8 w=24 nf=6 m=1
XM11 net10 net16 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=24 nf=6 m=1
XM12 net16 net16 net12 VDD sky130_fd_pr__pfet_01v8 l=0.8 w=24 nf=6 m=1
XM13 net13 net3 net11 VDD sky130_fd_pr__pfet_01v8 l=1.5 w=1 nf=1 m=1
XM14 net11 net3 VDD VDD sky130_fd_pr__pfet_01v8 l=1.5 w=1 nf=1 m=1
XM15 net14 net3 net13 VDD sky130_fd_pr__pfet_01v8 l=0.8 w=24 nf=6 m=1
XM16 net4 net3 net14 VDD sky130_fd_pr__pfet_01v8 l=0.8 w=24 nf=6 m=1
XM17 net15 net3 net4 VDD sky130_fd_pr__pfet_01v8 l=0.8 w=24 nf=6 m=1
XM18 net3 net3 net15 VDD sky130_fd_pr__pfet_01v8 l=0.8 w=24 nf=6 m=1
XM19 net3 Voutp VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM2 Y net16 net1 VDD sky130_fd_pr__pfet_01v8 l=0.8 w=24 nf=6 m=1
XM20 net16 net3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=8 nf=2 m=1
XM21 net0 net3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=8 nf=2 m=1
XM22 Voutp net16 net2 VDD sky130_fd_pr__pfet_01v8 l=0.8 w=24 nf=6 m=1
XM23 net2 net0 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=24 nf=6 m=1
XM3 net6 net0 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=24 nf=6 m=1
XM4 net1 net0 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=24 nf=6 m=1
XM5 net9 net0 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=24 nf=6 m=1
XM6 net9 net9 net7 VSS sky130_fd_pr__nfet_01v8 l=0.8 w=8 nf=2 m=1
XM7 net7 net9 VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=8 nf=2 m=1
XM8 net16 net9 net8 VSS sky130_fd_pr__nfet_01v8 l=0.8 w=8 nf=2 m=1
XM9 net8 net9 VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=8 nf=2 m=1
XQ1 VSS VSS X sky130_fd_pr__pnp_05v5_W0p68L0p68 m=1
XQ2 VSS VSS net5 sky130_fd_pr__pnp_05v5_W0p68L0p68 m=8
R2 Y VSS 25k
R3 Y net5 5.5k
R4 X VSS 25k
R5 Voutp net17 6.5k
R6 net17 net18 6.5k
R7 net18 net19 6.5k
R8 net19 VSS 6.5k
X1 VDD VSS Y X net0 icm_opamp_vdd_vss
.ends dut
