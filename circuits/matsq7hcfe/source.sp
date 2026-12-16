
.subckt dut VDD VSS VN VP VB1 VB2 VB3 VB4 VB5 VOUT VB6
.model DIODE D(IS=1e-14 N=1)
C1 VOUT net3 2p
C2 VOUT net4 2p
D1 VN VDD DIODE
D2 VP VDD DIODE
D3 VSS VP DIODE
D4 VSS VN DIODE
D5 VOUT VDD DIODE
D6 VSS VOUT DIODE
XM1 net0 VP net15 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM10 net7 VB3 net9 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM11 net11 net1 net6 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM12 net6 net10 net11 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM13 net12 net1 net7 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM14 net7 net10 net12 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM15 net11 VB4 net2 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM16 net12 VB4 net0 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM17 net2 net11 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM18 net0 net11 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM19 net13 net13 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM2 net9 VP net5 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM20 net1 net1 net13 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM21 net1 VB6 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM22 net10 VB5 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM23 net14 net14 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM24 net10 net10 net14 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM25 VOUT net7 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=48 nf=12 m=1
XM26 VOUT net12 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=6 m=1
XM3 net8 VN net5 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM4 net2 VN net15 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM5 net15 VB1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM6 net5 VB2 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM7 net8 net6 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM8 net9 net6 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM9 net6 VB3 net8 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
R1 net3 net0 2k
R2 net4 net9 2k
.ends dut
