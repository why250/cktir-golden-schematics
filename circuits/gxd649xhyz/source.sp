
.subckt constant_gm_reference VDD VSS
XM1 vbn vbn VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=1 w=8 nf=1 m=1
XM2 net2 vbn net0 VSS sky130_fd_pr__nfet_g5v0d10v5 l=1 w=32 nf=1 m=1
XM3 net1 vbp VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=1 w=16 nf=1 m=1
XM4 vbp vbp VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=1 w=16 nf=1 m=1
XM5 vbnc vbnc vbn VSS sky130_fd_pr__nfet_g5v0d10v5 l=1 w=8 nf=1 m=1
XM6 vbpc vbnc net2 VSS sky130_fd_pr__nfet_g5v0d10v5 l=1 w=8 nf=1 m=1
XM7 vbnc vbpc net1 VDD sky130_fd_pr__pfet_g5v0d10v5 l=1 w=16 nf=1 m=1
XM8 vbpc vbpc vbp VDD sky130_fd_pr__pfet_g5v0d10v5 l=1 w=16 nf=1 m=1
XMS1 s VSS VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=10 w=0.5 nf=1 m=1
XMS2 VDD s vbnc VSS sky130_fd_pr__nfet_g5v0d10v5 l=0.5 w=1 nf=1 m=1
XMS3 s vbn VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=0.5 w=2 nf=1 m=1
Rs net0 VSS 5kΩ
.ends constant_gm_reference
