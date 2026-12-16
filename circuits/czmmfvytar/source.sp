
.subckt dut VDD VSS Vin Vout
C1 net3 Vin 2p
C2 Vout VSS 2p
Cfb Vout net3 2p
XM1 net1 net3 VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=16 nf=4 m=1
XM2 net1 net3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=8 nf=2 m=1
XM3 net2 net1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=16 nf=4 m=1
XM4 net0 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=8 nf=2 m=1
XM5 Vout net2 VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=24 nf=6 m=1
XM6 Vout net0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=12 nf=4 m=1
R1 net2 net0 1.5k
.ends dut
