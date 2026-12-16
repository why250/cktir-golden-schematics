
.subckt dut VDD VSS VREF VBN V_DDREG
C1 VDD V_DDREG 50p
XM1 V_DDREG VGATE VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=600 nf=60 m=1
XM2 VGATE VREFSF V_DDREG V_DDREG sky130_fd_pr__pfet_01v8 l=1.5 w=80 nf=20 m=1
XM3 V_DDREG VREF VREFSF VSS sky130_fd_pr__nfet_01v8 l=1.5 w=80 nf=20 m=1
XM4 VREFSF VBN VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=16 nf=4 m=1
XM5 VGATE VBN VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=16 nf=4 m=1
.ends dut
