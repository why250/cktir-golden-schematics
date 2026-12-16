
.subckt cgcs_balun_lna VDD VSS von rfin vop ibias
CB1 net1 VSS 10pF
CC2 net0 rfin 5pF
LB rfin VSS 30nH
XM1 von net1 rfin VSS sky130_fd_pr__nfet_01v8 l=0.15 w=40 nf=8 m=1
XM2 vop net0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=80 nf=16 m=1
XMB ibias ibias VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=5 nf=1 m=1
R1 VDD von 300Ω
R2 VDD vop 210Ω
RA1 ibias net1 10kΩ
RG2 ibias net0 20kΩ
.ends cgcs_balun_lna
