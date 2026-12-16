
.subckt dut VDD VSS IIN+ IIN- CMFB-VGA VCTRL-A VBIAS VCTRL-BW Vout- Vin-AGC- Vin-AGC+ Vout+
XM1 net0 net7 IIN+ VSS sky130_fd_pr__nfet_01v8 l=0.15 w=16 nf=4 m=1
XM10 net4 VBIAS VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=16 nf=4 m=1
XM11 net5 VBIAS VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=16 nf=4 m=1
XM12 Vout- net6 VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=16 nf=4 m=1
XM13 net6 Vin-AGC- Vout- VDD sky130_fd_pr__pfet_01v8 l=0.15 w=16 nf=4 m=1
XM14 net6 VCTRL-BW VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=16 nf=4 m=1
XM15 Vin-AGC- Vin-AGC- VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=16 nf=4 m=1
XM16 Vin-AGC- net3 net9 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=16 nf=4 m=1
XM17 Vin-AGC+ Vin-AGC+ VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=16 nf=4 m=1
XM18 Vin-AGC+ net2 net9 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=16 nf=4 m=1
XM19 net9 VBIAS VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=16 nf=4 m=1
XM2 net7 IIN+ VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=16 nf=4 m=1
XM20 net10 Vin-AGC+ Vout+ VDD sky130_fd_pr__pfet_01v8 l=0.15 w=16 nf=4 m=1
XM21 net10 VCTRL-BW VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=16 nf=4 m=1
XM22 Vout+ net10 VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=16 nf=4 m=1
XM3 net1 net8 IIN- VSS sky130_fd_pr__nfet_01v8 l=0.15 w=16 nf=4 m=1
XM4 net8 IIN- VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=16 nf=4 m=1
XM5 net2 CMFB-VGA VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=16 nf=4 m=1
XM6 net3 CMFB-VGA VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=16 nf=4 m=1
XM7 net2 net1 net4 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=16 nf=4 m=1
XM8 net3 net0 net5 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=16 nf=4 m=1
XM9 net4 VCTRL-A net5 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=16 nf=4 m=1
R1 VDD net0 3k
R2 IIN+ VSS 2k
R3 VDD net7 3k
R4 VDD net1 3k
R5 IIN- VSS 2k
R6 VDD net8 3k
R7 VDD Vout- 3k
R8 VDD Vout+ 3k
.ends dut
