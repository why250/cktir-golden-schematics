
.subckt dut VDD VSS Vinp Vinn Vop Von
I1 VDD Vop DC 10u
I2 net1 VSS DC 20u
I3 VDD Von DC 10u
I4 net0 VSS DC 20u
XM1 net1 Vinp Vop Vop sky130_fd_pr__pfet_01v8 l=0.5 w=4 nf=1 m=1
XM2 VDD Vop net0 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=1 m=1
XM3 net0 Vinn Von Von sky130_fd_pr__pfet_01v8 l=0.5 w=4 nf=1 m=1
XM4 VDD Von net1 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=1 m=1
.ends dut
