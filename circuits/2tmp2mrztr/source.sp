
.subckt bootstrap_gate_driver VDD VIN VSS hinb hin sw linb
Cbs bst sw 1nF
XMB bst VDD VDD VSS sky130_fd_pr__nfet_g5v0d10v5 l=0.5 w=5 nf=1 m=8
XMC1 sw sw net4 sw sky130_fd_pr__nfet_g5v0d10v5 l=0.5 w=1 nf=1 m=1
XMC2 sw sw b sw sky130_fd_pr__nfet_g5v0d10v5 l=0.5 w=1 nf=1 m=1
XMH VIN net1 sw sw sky130_fd_pr__nfet_g5v0d10v5 l=0.5 w=5 nf=1 m=400
XML sw net0 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=0.5 w=5 nf=1 m=400
XMN1 net4 hinb VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=10 w=1 nf=1 m=1
XMN2 b hin VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=10 w=1 nf=1 m=1
XMNH1 net6 b sw sw sky130_fd_pr__nfet_g5v0d10v5 l=0.5 w=2 nf=1 m=1
XMNH2 net2 net6 sw sw sky130_fd_pr__nfet_g5v0d10v5 l=0.5 w=5 nf=1 m=2
XMNH3 net1 net2 sw sw sky130_fd_pr__nfet_g5v0d10v5 l=0.5 w=5 nf=1 m=10
XMNL1 net3 linb VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=0.5 w=2 nf=1 m=1
XMNL2 net5 net3 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=0.5 w=5 nf=1 m=2
XMNL3 net0 net5 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=0.5 w=5 nf=1 m=10
XMP1 net4 b bst bst sky130_fd_pr__pfet_g5v0d10v5 l=10 w=1 nf=1 m=1
XMP2 b net4 bst bst sky130_fd_pr__pfet_g5v0d10v5 l=10 w=1 nf=1 m=1
XMPH1 net6 b bst bst sky130_fd_pr__pfet_g5v0d10v5 l=0.5 w=4 nf=1 m=1
XMPH2 net2 net6 bst bst sky130_fd_pr__pfet_g5v0d10v5 l=0.5 w=5 nf=1 m=4
XMPH3 net1 net2 bst bst sky130_fd_pr__pfet_g5v0d10v5 l=0.5 w=5 nf=1 m=20
XMPL1 net3 linb VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=0.5 w=4 nf=1 m=1
XMPL2 net5 net3 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=0.5 w=5 nf=1 m=4
XMPL3 net0 net5 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=0.5 w=5 nf=1 m=20
.ends bootstrap_gate_driver
