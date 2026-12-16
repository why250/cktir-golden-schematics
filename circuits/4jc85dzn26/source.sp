
.subckt opamp_differential VDD VSS VIP VIN VOP VON params: gain=1e6 vocm=0
VCM ncm 0 DC {vocm}
EPLUS VOP ncm VIP VIN {gain/2}
EMINUS VON ncm VIN VIP {gain/2}
.ends opamp_differential

.subckt dut VDD VSS Vout Vinn
XM1 net13 net4 net2 VSS sky130_fd_pr__nfet_g5v0d10v5 l=1 w=16 nf=4 m=1
XM10 net9 net6 net15 VDD sky130_fd_pr__pfet_g5v0d10v5 l=1 w=32 nf=8 m=1
XM11 net11 net7 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=1 w=32 nf=8 m=1
XM12 net16 net7 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=1 w=32 nf=8 m=1
XM13 net12 net6 net11 VDD sky130_fd_pr__pfet_g5v0d10v5 l=1 w=32 nf=8 m=1
XM14 net17 net6 net16 VDD sky130_fd_pr__pfet_g5v0d10v5 l=1 w=32 nf=8 m=1
XM15 net12 net12 net14 VSS sky130_fd_pr__nfet_g5v0d10v5 l=1 w=16 nf=4 m=1
XM16 net0 net12 net1 VSS sky130_fd_pr__nfet_g5v0d10v5 l=1 w=16 nf=4 m=1
XM2 net6 net3 net13 VSS sky130_fd_pr__nfet_g5v0d10v5 l=1 w=16 nf=4 m=1
XM3 net18 net4 net8 VSS sky130_fd_pr__nfet_g5v0d10v5 l=1 w=16 nf=4 m=1
XM4 net4 net3 net18 VSS sky130_fd_pr__nfet_g5v0d10v5 l=1 w=16 nf=4 m=1
XM5 net7 net6 net19 VDD sky130_fd_pr__pfet_g5v0d10v5 l=1 w=32 nf=8 m=1
XM6 net19 net7 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=1 w=32 nf=8 m=1
XM7 net3 net6 net20 VDD sky130_fd_pr__pfet_g5v0d10v5 l=1 w=32 nf=8 m=1
XM8 net20 net7 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=1 w=32 nf=8 m=1
XM9 net15 net7 VDD VDD sky130_fd_pr__pfet_g5v0d10v5 l=1 w=32 nf=8 m=1
XQ1 VSS net10 net5 sky130_fd_pr__pnp_05v5_W0p68L0p68 m=8
XQ2 VSS net14 net8 sky130_fd_pr__pnp_05v5_W0p68L0p68 m=1
XQ3 VSS VSS net10 sky130_fd_pr__pnp_05v5_W0p68L0p68 m=8
XQ4 VSS VSS net14 sky130_fd_pr__pnp_05v5_W0p68L0p68 m=1
R1 net7 net6 5k
R2 net3 net4 5k
R3 net2 net5 7.85k
R4 net9 net10 5k
R5 net1 VSS 8k
R6 Vout net17 16k
R7 Vinn net0 16k
X1 VDD VSS net17 net0 Vinn Vout opamp_differential gain=1e6 vocm=1.65
.ends dut
