
.subckt ffe3_cml_driver VDD VSS txn txp den dep vcas vpre dp dn vmain dln dlp vpost
XM1 txn den net5 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=4 nf=1 m=16
XM2 txp dep net5 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=4 nf=1 m=16
XM3 txn dp net0 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=4 nf=1 m=48
XM4 txp dn net0 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=4 nf=1 m=48
XM5 txn dln net2 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=4 nf=1 m=16
XM6 txp dlp net2 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=4 nf=1 m=16
XMC1 net5 vcas net1 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=1 m=32
XMC2 net0 vcas net4 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=1 m=96
XMC3 net2 vcas net3 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=1 m=32
XMT1 net1 vpre VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=2 nf=1 m=32
XMT2 net4 vmain VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=2 nf=1 m=96
XMT3 net3 vpost VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=2 nf=1 m=32
RL1 VDD txn 50Ω
RL2 VDD txp 50Ω
.ends ffe3_cml_driver
