
.subckt low_power_line_driver VDD VSS iref vinp vinn vout
CC1 vout net1 1.5pF
CC2 vout net6 1.5pF
XM1 net4 vinp net3 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=30 nf=2 m=1
XM2 net5 vinn net3 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=30 nf=2 m=1
XMB0 iref iref VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=120 nf=10 m=1
XMB1 net8 iref VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=24 nf=2 m=1
XMB2 vbp iref VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=12 nf=1 m=1
XMBT net3 iref VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=48 nf=4 m=1
XMCN gp vbn gn VSS sky130_fd_pr__nfet_01v8 l=0.3 w=7.6 nf=1 m=1
XMCP gn vbp gp VDD sky130_fd_pr__pfet_01v8 l=0.3 w=7.6 nf=1 m=1
XMN7 net0 net0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=24 nf=2 m=1
XMN8 gn net0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.8 w=24 nf=2 m=1
XMNO vout gn VSS VSS sky130_fd_pr__nfet_01v8 l=0.3 w=48 nf=4 m=1
XMNT1 net7 net7 VSS VSS sky130_fd_pr__nfet_01v8 l=0.3 w=5.8 nf=1 m=1
XMNT2 vbn vbn net7 VSS sky130_fd_pr__nfet_01v8 l=0.3 w=3.8 nf=1 m=1
XMP3 net4 net4 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=51.2 nf=4 m=1
XMP4 net0 net4 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=51.2 nf=4 m=1
XMP5 net5 net5 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=51.2 nf=4 m=1
XMP6 gp net5 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=51.2 nf=4 m=1
XMPB0 net8 net8 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=51.2 nf=4 m=1
XMPB1 vbn net8 VDD VDD sky130_fd_pr__pfet_01v8 l=0.8 w=25.6 nf=2 m=1
XMPO vout gp VDD VDD sky130_fd_pr__pfet_01v8 l=0.3 w=252 nf=18 m=1
XMPT1 net2 net2 VDD VDD sky130_fd_pr__pfet_01v8 l=0.3 w=25.2 nf=2 m=1
RBAT gp gn 2MegΩ
RSH net2 vbp 100kΩ
RZ1 net1 gn 680Ω
RZ2 net6 gp 680Ω
.ends low_power_line_driver
