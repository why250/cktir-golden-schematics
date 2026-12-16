
.subckt dut VDD VSS PHI2 PHI1 phi1AZ VIP VON VIN VOP phi1RST
.model ideal_switch SW(RON=1 ROFF=1e12 VT=0.5 VH=0)
C1 VON net2 4p
C10 net14 net20 2p
C11 net5 net7 10p
C12 net3 net0 10p
C2 net9 net13 2p
C3 net15 net17 1p
C4 net4 net13 2p
C5 net13 net19 2p
C6 VOP net11 4p
C7 net10 net14 2p
C8 net16 net18 1p
C9 net21 net14 2p
XM1 net15 net9 net6 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=32 nf=8 m=1
XM2 net17 net4 net12 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=16 nf=4 m=1
XM3 net16 net10 net1 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=32 nf=8 m=1
XM4 net18 net21 net8 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=16 nf=4 m=1
S1 net3 net6 PHI2 VSS ideal_switch
S10 net9 net15 phi1AZ VSS ideal_switch
S11 net15 VON PHI2 VSS ideal_switch
S12 net17 VON PHI2 VSS ideal_switch
S13 net4 net17 phi1AZ VSS ideal_switch
S14 net13 VSS PHI1 VSS ideal_switch
S15 net19 VSS PHI2 VSS ideal_switch
S16 VIP net19 PHI1 VSS ideal_switch
S17 net8 net7 PHI2 VSS ideal_switch
S18 net0 net12 PHI1 VSS ideal_switch
S19 net7 VSS PHI1 VSS ideal_switch
S2 net5 net6 PHI1 VSS ideal_switch
S20 net7 VSS PHI1 VSS ideal_switch
S21 net0 VSS PHI2 VSS ideal_switch
S22 net0 VSS PHI2 VSS ideal_switch
S23 net8 net0 PHI1 VSS ideal_switch
S24 net7 net12 PHI2 VSS ideal_switch
S25 net14 net11 PHI2 VSS ideal_switch
S26 net10 net16 phi1AZ VSS ideal_switch
S27 net16 VOP PHI2 VSS ideal_switch
S28 net18 VOP PHI2 VSS ideal_switch
S29 net21 net18 phi1AZ VSS ideal_switch
S3 net1 net3 PHI2 VSS ideal_switch
S30 net14 VSS PHI1 VSS ideal_switch
S31 net20 VSS PHI2 VSS ideal_switch
S32 VIN net20 PHI1 VSS ideal_switch
S33 net15 net16 phi1RST VSS ideal_switch
S34 net17 net18 phi1RST VSS ideal_switch
S4 net1 net5 PHI1 VSS ideal_switch
S5 VDD net3 PHI1 VSS ideal_switch
S6 VDD net3 PHI1 VSS ideal_switch
S7 VDD net5 PHI2 VSS ideal_switch
S8 VDD net5 PHI2 VSS ideal_switch
S9 net13 net2 PHI2 VSS ideal_switch
.ends dut
