
.subckt dut VDD VSS VIN VOUT
CIN VIN net1 5p
CLOAD VOUT VSS 1p
XM1 VOUT net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=4 nf=2 m=1
XM2 VOUT net1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM3 net1 net0 net0 net0 sky130_fd_pr__pfet_01v8 l=2 w=0.5 nf=1 m=1
XM4 VOUT net0 net0 net0 sky130_fd_pr__pfet_01v8 l=2 w=0.5 nf=1 m=1
.ends dut
