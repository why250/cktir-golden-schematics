
.subckt dut VDD VSS VB2 Vip Voutp Voutn Vin VB1 VB3 CKS
.model ideal_switch SW(RON=1 ROFF=1e12 VT=0.5 VH=0)
C1 net1 Vip 2p
C2 Voutp VSS 200f
C3 Voutn VSS 200f
C4 net2 Vin 2p
C5 net11 net8 2p
XM1 VDD net1 net3 net3 sky130_fd_pr__nfet_01v8 l=0.25 w=48 nf=12 m=1
XM10 net0 net10 VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=6 nf=2 m=1
XM11 net7 VB1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=32 nf=8 m=1
XM12 net11 VB3 net7 net7 sky130_fd_pr__pfet_01v8 l=0.25 w=32 nf=8 m=1
XM13 net10 Vin net11 net11 sky130_fd_pr__pfet_01v8 l=0.25 w=32 nf=8 m=1
XM14 net10 net10 VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=32 nf=8 m=1
XM2 net3 Vip net5 net5 sky130_fd_pr__nfet_01v8 l=0.25 w=48 nf=12 m=1
XM3 net5 net9 VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=6 nf=2 m=1
XM4 net6 VB1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=32 nf=8 m=1
XM5 net8 VB3 net6 net6 sky130_fd_pr__pfet_01v8 l=0.25 w=32 nf=8 m=1
XM6 net9 Vip net8 net8 sky130_fd_pr__pfet_01v8 l=0.25 w=32 nf=8 m=1
XM7 net9 net9 VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=32 nf=8 m=1
XM8 VDD net2 net4 net4 sky130_fd_pr__nfet_01v8 l=0.25 w=48 nf=12 m=1
XM9 net4 Vin net0 net0 sky130_fd_pr__nfet_01v8 l=0.25 w=48 nf=12 m=1
R1 net1 VB2 100k
R2 net2 VB2 100k
S1 net5 Voutp CKS VSS ideal_switch
S2 net0 Voutn CKS VSS ideal_switch
.ends dut
