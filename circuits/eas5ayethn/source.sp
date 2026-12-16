
.subckt Main VDD VSS VIN VOUT VPHI1B VPHI2B VPHI1 VPHI2
C0 Vb1 VPHI1B 2p
C1 Vb2 VPHI2B 2p
C2 Vb3 VPHI1B 2p
C3 Vn1 VPHI1 5p
C4 Vn2 VPHI2 5p
C5 Vn3 VPHI1 5p
XM0 Vb1 Vn1 VIN VSS sky130_fd_pr__nfet_01v8 l=0.15 w=8 nf=2 m=1
XM1 Vb2 Vn2 Vn1 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=8 nf=2 m=1
XM2 Vb3 Vn3 Vn2 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=8 nf=2 m=1
XM3 VIN Vb1 Vn1 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=12 nf=4 m=1
XM4 Vn1 Vb2 Vn2 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=12 nf=4 m=1
XM5 Vn2 Vb3 Vn3 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=12 nf=4 m=1
XM6 Vn3 Vn3 VOUT VSS sky130_fd_pr__nfet_01v8 l=0.15 w=12 nf=4 m=1
.ends Main
