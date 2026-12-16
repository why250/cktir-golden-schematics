
.subckt dut VDD VSS RSTB IN2_off IN1
C1 So Ro 100f
XM1 So Ro VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=8 nf=2 m=1
XM10 net0 RSTB VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=4 nf=2 m=1
XM2 Ro So VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=8 nf=2 m=1
XM3 Y VDD X VSS sky130_fd_pr__nfet_01v8 l=0.15 w=4 nf=2 m=1
XM4 Ro IN2_off X VSS sky130_fd_pr__nfet_01v8 l=0.15 w=4 nf=2 m=1
XM5 So IN1 Y VSS sky130_fd_pr__nfet_01v8 l=0.15 w=4 nf=2 m=1
XM6 X So net0 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=4 nf=2 m=1
XM7 Y Ro net0 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=4 nf=2 m=1
XM8 So IN1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=8 nf=2 m=1
XM9 Ro IN2_off VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=8 nf=2 m=1
.ends dut
