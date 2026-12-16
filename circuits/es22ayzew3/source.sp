
.subckt dut VDD VDD/2 VSS PTIC NTIC C CLK NTIB PTIB B PTIA A NTIA SUM CLK_bar
XM1 net5 CLK_bar VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=12 nf=2 m=1
XM10 net11 CLK VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=6 nf=2 m=1
XM11 SUM NTIA VDD/2 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=6 nf=2 m=1
XM12 SUM A VDD/2 VDD sky130_fd_pr__pfet_g5v0d10v5 l=0.5 w=12 nf=2 m=1
XM2 net0 NTIC net11 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=6 nf=2 m=1
XM21 net4 NTIB net2 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=6 nf=2 m=1
XM22 net4 B net2 VDD sky130_fd_pr__pfet_g5v0d10v5 l=0.5 w=12 nf=2 m=1
XM23 net6 PTIB net3 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=6 nf=2 m=1
XM24 net6 B net3 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=12 nf=2 m=1
XM25 net4 B net6 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=6 nf=2 m=1
XM26 net4 NTIB net6 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=12 nf=2 m=1
XM27 net7 PTIA net4 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=6 nf=2 m=1
XM28 net7 A net4 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=12 nf=2 m=1
XM29 SUM A net7 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=6 nf=2 m=1
XM3 net5 PTIC net0 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=12 nf=2 m=1
XM30 SUM NTIA net7 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=12 nf=2 m=1
XM31 net4 B net0 VSS sky130_fd_pr__nfet_g5v0d10v5 l=0.5 w=6 nf=2 m=1
XM32 net4 PTIB net0 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=12 nf=2 m=1
XM33 net1 NTIB net3 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=6 nf=2 m=1
XM34 net1 B net3 VDD sky130_fd_pr__pfet_g5v0d10v5 l=0.5 w=12 nf=2 m=1
XM35 net8 PTIB net0 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=6 nf=2 m=1
XM36 net8 B net0 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=12 nf=2 m=1
XM37 net1 B net8 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=6 nf=2 m=1
XM38 net1 NTIB net8 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=12 nf=2 m=1
XM39 SUM A net1 VSS sky130_fd_pr__nfet_g5v0d10v5 l=0.5 w=6 nf=2 m=1
XM4 net2 C net11 VSS sky130_fd_pr__nfet_g5v0d10v5 l=0.5 w=6 nf=2 m=1
XM40 SUM PTIA net1 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=12 nf=2 m=1
XM41 net1 B net2 VSS sky130_fd_pr__nfet_g5v0d10v5 l=0.5 w=6 nf=2 m=1
XM42 net1 PTIB net2 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=12 nf=2 m=1
XM43 SUM CLK VDD/2 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=12 nf=2 m=1
XM5 net5 C net9 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=12 nf=2 m=1
XM6 net9 NTIC net2 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=12 nf=2 m=1
XM7 net5 C net3 VDD sky130_fd_pr__pfet_g5v0d10v5 l=0.5 w=12 nf=2 m=1
XM8 net10 C net11 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=6 nf=2 m=1
XM9 net3 PTIC net10 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=6 nf=2 m=1
.ends dut
