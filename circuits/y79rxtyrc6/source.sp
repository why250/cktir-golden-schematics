
.subckt widlar_bandgap VCC VSS vout
XMP1 net7 net7 VCC VCC sky130_fd_pr__pfet_g5v0d10v5 l=8 w=80 nf=1 m=1
XMP1C net3 net3 net7 VCC sky130_fd_pr__pfet_g5v0d10v5 l=8 w=80 nf=1 m=2
XMP2 net6 net7 VCC VCC sky130_fd_pr__pfet_g5v0d10v5 l=8 w=80 nf=1 m=4
XMP2C vout net3 net6 VCC sky130_fd_pr__pfet_g5v0d10v5 l=8 w=80 nf=1 m=8
XMS1 net5 vout VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=2 w=2 nf=1 m=1
XMS2 net3 net5 VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=4 w=0.5 nf=1 m=1
XQ1 net1 net1 VSS VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ2 net0 net1 net4 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=8
XQ3 vout net0 VSS VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ4 net3 vout net2 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
R1 vout net1 10kΩ
R2 vout net0 10kΩ
R3 net4 VSS 1.63kΩ
R4 net2 VSS 11kΩ
RST VCC net5 2MegΩ
.ends widlar_bandgap
