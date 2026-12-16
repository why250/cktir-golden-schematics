
.subckt dut VDD VSS IBIAS VIN_P VIN_N VOUT
XM0 net35 VIN_P net20 VDD sky130_fd_pr__pfet_01v8 l=1 w=64 nf=11 m=10
XM1 net20 VB1 VDD VDD sky130_fd_pr__pfet_01v8 l=1.5 w=16 nf=3 m=10
XM10 net44 VB3 VSS VSS sky130_fd_pr__nfet_01v8 l=1.5 w=8 nf=2 m=1
XM11 VB4 VB3 VSS VSS sky130_fd_pr__nfet_01v8 l=1.5 w=8 nf=2 m=1
XM12 net8 VB1 VDD VDD sky130_fd_pr__pfet_01v8 l=1.5 w=16 nf=3 m=1
XM13 net16 VB4 net36 VDD sky130_fd_pr__pfet_01v8 l=1.5 w=16 nf=3 m=10
XM14 VOUT VB4 net7 VDD sky130_fd_pr__pfet_01v8 l=1.5 w=16 nf=3 m=10
XM15 VB1 VB4 net8 VDD sky130_fd_pr__pfet_01v8 l=1.5 w=16 nf=3 m=1
XM2 net9 VIN_N net20 VDD sky130_fd_pr__pfet_01v8 l=1 w=64 nf=11 m=10
XM3 net36 net16 VDD VDD sky130_fd_pr__pfet_01v8 l=0.72 w=4 nf=1 m=10
XM4 net7 net16 VDD VDD sky130_fd_pr__pfet_01v8 l=0.72 w=4 nf=1 m=10
XM5 net16 VB2 net35 VSS sky130_fd_pr__nfet_01v8 l=1.5 w=16 nf=3 m=5
XM6 VOUT VB2 net9 VSS sky130_fd_pr__nfet_01v8 l=1.5 w=16 nf=3 m=5
XM7 net35 VB3 VSS VSS sky130_fd_pr__nfet_01v8 l=1.5 w=8 nf=2 m=10
XM8 net9 VB3 VSS VSS sky130_fd_pr__nfet_01v8 l=1.5 w=8 nf=2 m=10
XM9 VB3 VB2 net44 VSS sky130_fd_pr__nfet_01v8 l=1.5 w=16 nf=3 m=1
r0_1__dmy0 VB2 net33 1k
r0_10__dmy0 net26 net5 1k
r0_11__dmy0 net5 net21 1k
r0_12__dmy0 net21 net31 1k
r0_13__dmy0 net31 net29 1k
r0_14__dmy0 net29 net32 1k
r0_15__dmy0 net32 net19 1k
r0_16__dmy0 net19 net17 1k
r0_17__dmy0 net17 net39 1k
r0_18__dmy0 net39 net28 1k
r0_19__dmy0 net28 net3 1k
r0_2__dmy0 net33 net10 1k
r0_20__dmy0 net3 VB3 1k
r0_3__dmy0 net10 net6 1k
r0_4__dmy0 net6 net1 1k
r0_5__dmy0 net1 net40 1k
r0_6__dmy0 net40 net4 1k
r0_7__dmy0 net4 net23 1k
r0_8__dmy0 net23 net41 1k
r0_9__dmy0 net41 net26 1k
R1 IBIAS VB2 0.01
r2_1__dmy0 VB1 net2 1k
r2_10__dmy0 net42 net24 1k
r2_11__dmy0 net24 net45 1k
r2_12__dmy0 net45 net37 1k
r2_13__dmy0 net37 net11 1k
r2_14__dmy0 net11 net27 1k
r2_15__dmy0 net27 net13 1k
r2_16__dmy0 net13 net30 1k
r2_17__dmy0 net30 net12 1k
r2_18__dmy0 net12 net25 1k
r2_19__dmy0 net25 net34 1k
r2_2__dmy0 net2 net18 1k
r2_20__dmy0 net34 VB4 1k
r2_3__dmy0 net18 net15 1k
r2_4__dmy0 net15 net0 1k
r2_5__dmy0 net0 net38 1k
r2_6__dmy0 net38 net14 1k
r2_7__dmy0 net14 net22 1k
r2_8__dmy0 net22 net43 1k
r2_9__dmy0 net43 net42 1k
.ends dut
