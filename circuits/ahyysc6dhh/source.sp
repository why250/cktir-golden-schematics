
.subckt ptat_reference VDD VSS iout
XMN1 net0 net1 net9 VSS sky130_fd_pr__nfet_g5v0d10v5 l=4 w=16 nf=2 m=1
XMN1C net1 VBN net0 VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=32 nf=8 m=1
XMN2 net8 net1 net5 VSS sky130_fd_pr__nfet_g5v0d10v5 l=4 w=16 nf=2 m=1
XMN2C VP VBN net8 VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=32 nf=8 m=1
XMNB VBN VBN net10 VSS sky130_fd_pr__nfet_g5v0d10v5 l=4 w=1 nf=1 m=1
XMNS VBP VBN net12 VSS sky130_fd_pr__nfet_g5v0d10v5 l=4 w=1 nf=1 m=1
XMP1 net2 VP VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=4 w=16 nf=2 m=1
XMP1C net1 VBP net2 VDD sky130_fd_pr__pfet_g5v0d10v5 l=4 w=64 nf=16 m=1
XMP2 net7 VP VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=4 w=16 nf=2 m=1
XMP2C VP VBP net7 VDD sky130_fd_pr__pfet_g5v0d10v5 l=4 w=64 nf=16 m=1
XMP3 net6 VP VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=4 w=16 nf=2 m=1
XMP3C iout VBP net6 VDD sky130_fd_pr__pfet_g5v0d10v5 l=4 w=64 nf=16 m=1
XMPB VBN VP VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=4 w=4 nf=1 m=1
XMPB2 VBP VBP VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=4 w=1 nf=1 m=1
XMS1 net1 net4 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=4 w=0.42 nf=1 m=1
XMS2 VBN net4 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=4 w=0.42 nf=1 m=1
XMS3 net4 VP VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=4 w=16 nf=2 m=1
XMS4 net4 VP VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=20 w=0.42 nf=1 m=1
XQ1 VSS VSS net9 sky130_fd_pr__pnp_05v5_W3p40L3p40 m=1
XQ2 VSS VSS net11 sky130_fd_pr__pnp_05v5_W3p40L3p40 m=8
XQ3 VSS VSS net10 sky130_fd_pr__pnp_05v5_W3p40L3p40 m=1
XQ4 VSS VSS net12 sky130_fd_pr__pnp_05v5_W3p40L3p40 m=1
XR1 net5 net11 VSS sky130_fd_pr__res_high_po w=1 l=15
.ends ptat_reference
