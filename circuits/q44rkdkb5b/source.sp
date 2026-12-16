
.subckt dut VDD VSS Vout Vinn Vin Voutp Vcont Voutn
I1 net3 VSS DC 200u
I2 VDD net7 DC 60u
XM1 Vout Voutp net2 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=12 nf=4 m=1
XM10 Vinn Vout net6 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=3 nf=1 m=1
XM11 net6 net0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.3 w=6 nf=2 m=1
XM12 net0 Voutn net7 VDD sky130_fd_pr__pfet_01v8 l=0.3 w=8 nf=2 m=1
XM13 net8 Vcont net7 VDD sky130_fd_pr__pfet_01v8 l=0.3 w=8 nf=2 m=1
XM14 net0 net0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.3 w=4 nf=1 m=1
XM15 net8 net8 VSS VSS sky130_fd_pr__nfet_01v8 l=0.3 w=4 nf=1 m=1
XM2 Vinn Vin net2 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=12 nf=4 m=1
XM3 Vout net4 net1 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=12 nf=4 m=1
XM4 Vinn net5 net1 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=12 nf=4 m=1
XM5 net1 net0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.3 w=8 nf=2 m=1
XM6 net4 Vin net3 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=12 nf=4 m=1
XM7 net5 Voutp net3 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=12 nf=4 m=1
XM8 net2 net8 VSS VSS sky130_fd_pr__nfet_01v8 l=0.3 w=8 nf=2 m=1
XM9 Vout Vinn net6 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=3 nf=1 m=1
R1 VDD Vout 4k
R2 VDD Vinn 4k
R3 VDD net4 4k
R4 VDD net5 4k
.ends dut
