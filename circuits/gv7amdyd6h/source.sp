
.subckt Main VDD VSS
XM1 net4 net4 net1 VSS sky130_fd_pr__nfet_g5v0d10v5 l=1 w=12 nf=3 m=1
XM2 net3 net4 net5 VSS sky130_fd_pr__nfet_g5v0d10v5 l=1 w=12 nf=3 m=1
XM3 net4 net3 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=1 w=24 nf=6 m=1
XM4 net3 net3 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=1 w=24 nf=6 m=1
XM5 net2 net3 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=1 w=24 nf=6 m=1
XM6 net6 net3 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=1 w=24 nf=6 m=1
XQ1 VSS net2 net0 sky130_fd_pr__pnp_05v5_W0p68L0p68 m=8
XQ2 VSS VSS net2 sky130_fd_pr__pnp_05v5_W0p68L0p68 m=8
XQ3 VSS net6 net5 sky130_fd_pr__pnp_05v5_W0p68L0p68 m=1
XQ4 VSS VSS net6 sky130_fd_pr__pnp_05v5_W0p68L0p68 m=1
R1 net1 net0 5.2k
.ends Main
