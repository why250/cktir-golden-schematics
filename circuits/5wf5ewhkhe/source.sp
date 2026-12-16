
.subckt class_f_pa VSS vin ibias vout vdd_pa
C0 vout VSS 2.2pF
C3 net1 net0 1.4pF
CB vout net1 20pF
CIN net2 vin 5pF
L0 vout VSS 2nH
L3 net1 net0 0.3nH
LD vdd_pa net0 10nH
XM1 net0 net2 VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=800 nf=160 m=1
XMB ibias ibias VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=80 nf=16 m=1
RB net2 ibias 5kΩ
RL vout VSS 50Ω
.ends class_f_pa
