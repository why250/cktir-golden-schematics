
.subckt dut VDD VSS VBP Vin Vout
XM1 net0 VBP VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=8 nf=2 m=1
XM2 net1 Vin net0 net0 sky130_fd_pr__pfet_01v8 l=0.5 w=8 nf=2 m=1
XM3 net1 net2 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=4 nf=1 m=1
XM4 net2 Vout net0 net0 sky130_fd_pr__pfet_01v8 l=0.5 w=8 nf=2 m=1
XM5 net2 net2 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=4 nf=1 m=1
XM6 VDD net0 Vout Vout sky130_fd_pr__nfet_01v8 l=0.25 w=12 nf=4 m=1
XM7 Vout net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=6 nf=2 m=1
.ends dut
