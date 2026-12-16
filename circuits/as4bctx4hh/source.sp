
.subckt dut VDD VSS CLKB CLKBBST CLKBDELAY CLK VBTSTRP Vix
C1 net0 net1 5p
XM1 VDD CLKBBST net0 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=12 nf=4 m=1
XM10 net3 CLKB VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=4 nf=2 m=1
XM2 net1 VBTSTRP Vix VSS sky130_fd_pr__nfet_01v8 l=0.25 w=4 nf=2 m=1
XM3 net1 CLKB VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=4 nf=2 m=1
XM4 VBTSTRP net2 net0 net0 sky130_fd_pr__pfet_01v8 l=0.25 w=16 nf=4 m=1
XM5 net2 VBTSTRP net1 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=4 nf=2 m=1
XM6 net2 CLK VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=8 nf=4 m=1
XM7 net2 CLKBDELAY CLKB VSS sky130_fd_pr__nfet_01v8 l=0.25 w=4 nf=2 m=1
XM8 VBTSTRP VDD net3 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=4 nf=2 m=1
XM9 net3 CLKB VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=8 nf=4 m=1
.ends dut
