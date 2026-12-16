
.subckt L3_gm_cell_FV IOUTN IOUTP VINN VINP VCMFB VB1 VB2 VB3 VB4 VB5 VB6 VB7 VDD VSS
XM0 VXN VINP net13 net13 sky130_fd_pr__nfet_01v8 l=0.2 w=25 nf=25 m=5
XM1 VXP VINN net13 net13 sky130_fd_pr__nfet_01v8 l=0.2 w=25 nf=25 m=5
XM10 net32 VB5 net33 VSS sky130_fd_pr__nfet_01v8 l=0.3 w=25 nf=25 m=1
XM11 IOUTP VB4 net32 VSS sky130_fd_pr__nfet_01v8 l=0.2 w=25 nf=25 m=1
XM12 net31 VB2 net15 VDD sky130_fd_pr__pfet_01v8 l=0.3 w=25 nf=25 m=1
XM13 IOUTP VB3 net31 VDD sky130_fd_pr__pfet_01v8 l=0.2 w=25 nf=25 m=1
XM14 net37 VB2 net16 VDD sky130_fd_pr__pfet_01v8 l=0.3 w=25 nf=25 m=1
XM15 IOUTN VB3 net37 VDD sky130_fd_pr__pfet_01v8 l=0.2 w=25 nf=25 m=1
XM16 IOUTN VB4 net17 VSS sky130_fd_pr__nfet_01v8 l=0.2 w=25 nf=25 m=1
XM17 net17 VB5 net18 VSS sky130_fd_pr__nfet_01v8 l=0.3 w=25 nf=25 m=1
XM18 net18 VB5 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24.75 nf=25 m=2
XM19 net33 VB5 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24.75 nf=25 m=2
XM2 VXN VINP net14 net14 sky130_fd_pr__pfet_01v8 l=0.2 w=25 nf=25 m=5
XM21 net13 VCMFB VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=25 nf=25 m=4
XM24 net16 VB1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=25 nf=25 m=2
XM25 net15 VB1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=25 nf=25 m=2
XM26 net14 VB1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=25 nf=25 m=4
XM3 VXP VINN net14 net14 sky130_fd_pr__pfet_01v8 l=0.2 w=25 nf=25 m=5
XM4 net33 VB7 VXP VDD sky130_fd_pr__pfet_01v8 l=0.2 w=25 nf=25 m=1
XM5 net15 VB6 VXP VSS sky130_fd_pr__nfet_01v8 l=0.2 w=25 nf=25 m=1
XM6 net16 VB6 VXN VSS sky130_fd_pr__nfet_01v8 l=0.2 w=25 nf=25 m=1
XM7 net18 VB7 VXN VDD sky130_fd_pr__pfet_01v8 l=0.2 w=25 nf=25 m=1
.ends L3_gm_cell_FV
