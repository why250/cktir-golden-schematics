
.subckt self_biased_bandgap VDD VSS vref
XMN1 net8 net2 net12 VSS sky130_fd_pr__nfet_g5v0d10v5 l=8 w=4 nf=1 m=8
XMN1C net2 net2 net8 net8 sky130_fd_pr__nfet_g5v0d10v5 l=1 w=4 nf=1 m=4
XMN2 net7 net2 net11 VSS sky130_fd_pr__nfet_g5v0d10v5 l=8 w=4 nf=1 m=8
XMN2C net4 net2 net7 net7 sky130_fd_pr__nfet_g5v0d10v5 l=1 w=4 nf=1 m=4
XMP1 net1 net5 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=8 w=4 nf=1 m=16
XMP1C net2 net4 net1 VDD sky130_fd_pr__pfet_g5v0d10v5 l=8 w=4 nf=1 m=16
XMP2 net3 net5 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=8 w=4 nf=1 m=16
XMP2C net5 net4 net3 VDD sky130_fd_pr__pfet_g5v0d10v5 l=8 w=4 nf=1 m=16
XMP3 net6 net5 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=8 w=4 nf=1 m=16
XMP3C vref net4 net6 VDD sky130_fd_pr__pfet_g5v0d10v5 l=8 w=4 nf=1 m=16
XMS1 net0 VSS VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=20 w=0.42 nf=1 m=1
XMS2 net5 net0 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=8 w=0.42 nf=1 m=1
XMS3 net0 net12 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=0.5 w=4 nf=1 m=8
XQ1 VSS VSS net12 sky130_fd_pr__pnp_05v5_W0p68L0p68 m=2
XQ2 VSS VSS net10 sky130_fd_pr__pnp_05v5_W0p68L0p68 m=16
XQ3 VSS VSS net9 sky130_fd_pr__pnp_05v5_W0p68L0p68 m=2
XR1 net11 net10 VSS sky130_fd_pr__res_high_po w=1 l=32.7
XR2 vref net9 VSS sky130_fd_pr__res_high_po w=1 l=247
XRC net5 net4 VSS sky130_fd_pr__res_high_po w=0.35 l=70
.ends self_biased_bandgap
