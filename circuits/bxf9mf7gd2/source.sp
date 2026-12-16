
.subckt bandgap_reference VDD VSS Vref
C1 net1 VSS 1p
C2 Vref VSS 1p
C3 Vref VSS 1p
XM1 net6 net6 VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=4 nf=1 m=1
XM10 net8 Vref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=4 nf=1 m=1
XM11 net1 net8 VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=4 nf=1 m=1
XM12 Vref net1 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=20 nf=1 m=1
XM2 net4 net6 VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=4 nf=1 m=1
XM3 net3 net1 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=20 nf=1 m=1
XM4 net5 net1 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=20 nf=1 m=1
XM5 net1 net3 net4 VSS sky130_fd_pr__nfet_01v8 l=1 w=16 nf=1 m=1
XM6 net7 net5 net4 VSS sky130_fd_pr__nfet_01v8 l=1 w=16 nf=1 m=1
XM7 net7 net7 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=10 nf=1 m=1
XM8 net1 net7 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=10 nf=1 m=1
XM9 net8 Vref VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=4 nf=1 m=1
XQ1 net3 net3 VSS VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ10 net2 net2 VSS VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ11 net2 net2 VSS VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ2 net0 net0 VSS VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ3 net0 net0 VSS VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ4 net0 net0 VSS VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ5 net0 net0 VSS VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ6 net0 net0 VSS VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ7 net0 net0 VSS VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ8 net0 net0 VSS VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ9 net0 net0 VSS VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
R1 VDD net6 100k
R2 net5 net0 3k
R3 net8 VSS 100k
R4 Vref net2 24k
.ends bandgap_reference
