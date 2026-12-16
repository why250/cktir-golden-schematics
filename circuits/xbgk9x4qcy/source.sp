
.subckt limiting_amp_oc VDD VSS vinp vinn voutp voutn
Cf1 net3 VSS 20pF
Cf2 net4 VSS 20pF
IREF VDD net1 DC 50uA
XM1a x1 vinp net7 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=10 nf=1 m=1
XM1b y1 vinn net7 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=10 nf=1 m=1
XM2a x2 y1 net5 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=10 nf=1 m=1
XM2b net6 x1 net5 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=10 nf=1 m=1
XM3a voutn net6 net2 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=10 nf=1 m=1
XM3b voutp x2 net2 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=10 nf=1 m=1
XMB net1 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=2 nf=1 m=1
XMo1 y1 net3 net0 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=8 nf=1 m=1
XMo2 x1 net4 net0 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=8 nf=1 m=1
XMT1 net7 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=1 m=1
XMT2 net5 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=1 m=1
XMT3 net2 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=1 m=1
XMTo net0 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=4 nf=1 m=1
R1a VDD x1 2kΩ
R1b VDD y1 2kΩ
R2a VDD x2 2kΩ
R2b VDD net6 2kΩ
R3a VDD voutn 2kΩ
R3b VDD voutp 2kΩ
Rf1 voutp net3 200kΩ
Rf2 voutn net4 200kΩ
.ends limiting_amp_oc
