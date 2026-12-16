
.subckt dut VSS VDD VINP VINN IREF VOUTP VOUTN
CFD net23 net5 8p
L1A net20 net2 0.5n
L1B net21 net7 0.5n
L2A net0 net22 0.5n
L2B net28 net18 0.5n
L3A net3 net27 0.5n
L3B net13 net24 0.5n
L4A net14 net4 0.5n
L4B net17 net15 0.5n
LOA net12 VOUTN 0.4n
LOB net6 VOUTP 0.4n
XQ1A net2 VINP net9 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=4
XQ1B net7 VINN net9 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=4
XQ2A net22 net7 net16 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=4
XQ2B net18 net2 net16 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=4
XQ3A net27 net18 net26 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=4
XQ3B net24 net22 net26 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=4
XQ4A net4 net24 net1 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=4
XQ4B net15 net27 net1 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=4
XQOA VOUTN net15 net10 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=8
XQOB VOUTP net4 net10 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=8
R1A VDD net20 150
R1B VDD net21 150
R2A VDD net0 150
R2B VDD net28 150
R3A VDD net3 150
R3B VDD net13 150
R4A VDD net14 150
R4B VDD net17 150
RFA VOUTP net23 5Meg
RFB VOUTN net5 5Meg
RLA VDD net8 50k
RLB VDD net11 50k
ROA VDD net12 100
ROB VDD net6 100
XEA net8 net23 net25 VSS sky130_fd_pr__nfet_01v8 l=1 w=8 nf=2 m=1
XEB net11 net5 net25 VSS sky130_fd_pr__nfet_01v8 l=1 w=8 nf=2 m=1
XIA net2 net8 net19 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=20 nf=4 m=1
XIB net7 net11 net19 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=20 nf=4 m=1
XREF IREF IREF VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=10 nf=2 m=1
XT1 net9 IREF VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=160 nf=32 m=1
XT2 net16 IREF VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=160 nf=32 m=1
XT3 net26 IREF VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=160 nf=32 m=1
XT4 net1 IREF VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=160 nf=32 m=1
XTE net25 IREF VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=4 nf=1 m=1
XTI net19 IREF VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=40 nf=8 m=1
XTO net10 IREF VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=240 nf=40 m=1
.ends dut
