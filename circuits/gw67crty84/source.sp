
.subckt dut VDD VSS Vin+ Vin- Vout
C1 Vout net2 2p
CL Vout VSS 2p
XM1 net3 net3 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=12 nf=4 m=1
XM10 net8 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM11 net9 net9 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=12 nf=4 m=1
XM12 net7 net3 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM13 VDD Vin- net10 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM14 net10 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=6 nf=2 m=1
XM15 net11 net6 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=12 nf=4 m=1
XM16 net4 net9 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=12 nf=4 m=1
XM17 net1 net3 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=12 nf=4 m=1
XM18 net1 VDD net11 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM19 net11 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM2 net1 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=6 nf=2 m=1
XM20 net0 net3 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=12 nf=4 m=1
XM21 net0 VDD net4 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM22 net4 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM23 Vout net3 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=36 nf=9 m=1
XM24 Vout net0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=6 m=1
XM3 net5 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=6 nf=2 m=1
XM4 VDD Vin+ net5 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM5 net6 net6 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=12 nf=4 m=1
XM6 net6 Vin+ net8 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM7 net9 Vin- net8 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM8 net4 net5 net7 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM9 net11 net10 net7 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
R3 net2 net0 2k
Rb1 net3 VSS 30k
Rb2 VDD net1 30k
.ends dut
