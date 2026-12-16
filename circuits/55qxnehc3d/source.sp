
.subckt dut VDD VSS Vin PHI2 PHI2b PHI1 PHI1b
.model PNP PNP(IS=1e-16 BF=50 VAF=50)
C1 net3 VSS 15p
I1 VDD net0 DC 100u
I2 net4 VSS DC 100u
Q1 net1 PHI2 net0 PNP m=1
XQ10 VSS net2 net5 sky130_fd_pr__pnp_05v5_W0p68L0p68 m=1
Q2 net5 PHI2b net0 PNP m=1
XQ3 net5 PHI1 net4 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ4 net1 PHI1b net4 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ5 VSS Vin net1 sky130_fd_pr__pnp_05v5_W0p68L0p68 m=1
XQ6 VDD Vin net5 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ7 VDD net2 net1 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ8 VDD net1 net2 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ9 VSS net5 net2 sky130_fd_pr__pnp_05v5_W0p68L0p68 m=1
R1 net3 net2 50
.ends dut
