
.subckt dut VDD VSS Vcmfb V3 Vin- Vin+ Vout+ Vout- v1 v2
C1 Vout+ VSS 3n
C2 Vout- VSS 3n
XM1 net0 net12 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM10 net8 net2 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM11 net2 v2 net8 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM12 net4 net12 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM13 net12 Vin+ net4 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM14 net12 v1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM15 net2 net13 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM16 net5 net13 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM17 net13 Vin- net5 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM18 net13 v1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM19 net1 net13 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM2 Vout+ V3 net0 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM20 Vout- V3 net1 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM21 net11 Vcmfb VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM22 net11 net3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM23 Vout- v2 net11 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM24 net7 net3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM25 net1 v2 net7 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM26 net11 Vin+ net5 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM27 net9 net3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM28 net3 v2 net9 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM29 net2 v2 net15 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM3 net10 Vcmfb VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM30 net15 net3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM31 net3 v2 net14 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM32 net14 net2 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM4 net10 net2 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM5 Vout+ v2 net10 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM6 net3 net12 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XM7 net6 net2 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM8 net0 v2 net6 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XM9 net10 Vin- net4 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
.ends dut
