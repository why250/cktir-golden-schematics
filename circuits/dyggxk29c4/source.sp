
.subckt xfmr p_minus p_plus s_minus s_plus params: lp=1n ls=1n k=1
LP p_plus p_minus {lp}
LS s_plus s_minus {ls}
K1 LP LS {k}
.ends xfmr

.subckt class_ab_pa VDD VSS rfin ibias vcas rfout
C1 VSS net4 3.2pF
C2 net0 VSS 3.2pF
C3 net5 net3 0.5pF
CB ibias VSS 10pF
CS rfout VSS 1.75pF
LF1 VDD net4 3nH
LF2 VDD net0 3nH
XM1 net1 net3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=400 nf=80 m=1
XM2 net2 net5 VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=400 nf=80 m=1
XM3 net4 vcas net1 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=400 nf=80 m=1
XM4 net0 vcas net2 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=400 nf=80 m=1
XMB ibias ibias VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=10 nf=2 m=1
Rg1 net3 ibias 600Ω
Rg2 ibias net5 600Ω
RL rfout VSS 50Ω
X1 VSS rfin net5 net3 xfmr lp=0.9n ls=6n k=0.8
X2 net0 net4 VSS rfout xfmr lp=2.4n ls=1.6n k=0.8
.ends class_ab_pa
