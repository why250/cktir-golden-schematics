
.subckt dut VDD VSS Vin ViP VB1 VB2 Voutp Voutn phi1 phi2 VCMFB VCM VB3 VB5 VB6 VB4
C1 net15 net17 3p
C2 net17 net16 3p
C3 net13 net18 3p
C4 net18 net14 3p
C5 Voutp VCMFB 1p
C6 net8 net4 1p
C7 VCMFB Voutn 1p
C8 net4 net9 1p
XM1 net11 VB1 net5 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM10 net12 VB2 net0 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=6 nf=2 m=1
XM11 net14 VB5 net13 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=4 nf=1 m=1
XM12 net13 VB6 net14 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=2 nf=1 m=1
XM13 net16 VB5 net15 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=4 nf=1 m=1
XM14 net15 VB6 net16 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=2 nf=1 m=1
XM15 Voutp net15 VDD VDD sky130_fd_pr__pfet_01v8 l=0.35 w=128 nf=16 m=1
XM16 Voutp net16 VSS VSS sky130_fd_pr__nfet_01v8 l=0.35 w=64 nf=8 m=1
XM17 Voutn net13 VDD VDD sky130_fd_pr__pfet_01v8 l=0.35 w=128 nf=16 m=1
XM18 Voutn net14 VSS VSS sky130_fd_pr__nfet_01v8 l=0.35 w=64 nf=8 m=1
XM19 net14 VB4 NF1 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM2 net19 VB1 net6 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=64 nf=16 m=1
XM20 net16 VB4 NF2 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM21 NF1 VB2 net1 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=6 m=1
XM22 NF2 VB2 net3 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=6 m=1
XM23 net20 VCMFB net2 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM25 net8 phi1 Voutp VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM26 VCM phi2 net8 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM27 net4 phi1 VCMFB VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM28 VB2 phi2 net4 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM29 net9 phi1 Voutn VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM3 NF1 Vin net11 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM30 VCM phi2 net9 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM31 net20 net20 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM32 NF1 net20 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM33 NF2 net20 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM4 NF2 ViP net11 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=24 nf=6 m=1
XM5 net19 Vin net12 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
XM6 net10 VB1 net7 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=64 nf=16 m=1
XM7 net13 VB3 net19 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=48 nf=12 m=1
XM8 net15 VB3 net10 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=48 nf=12 m=1
XM9 net10 ViP net12 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=4 m=1
R1 VDD net5 100
R2 VDD net6 100
R3 VDD net7 100
R4 net0 VSS 100
R5 Voutp net17 15k
R6 Voutn net18 15k
R7 net1 VSS 100
R8 net3 VSS 100
R9 net2 VSS 100
.ends dut
