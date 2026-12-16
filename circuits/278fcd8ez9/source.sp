
.subckt charge_sensitive_amplifier VDD VSS ibias in out vref
CF out in 100fF
XM1 net0 in VSS VSS sky130_fd_pr__nfet_01v8 l=0.4 w=180 nf=30 m=1
XM2 net0 vbp VDD VDD sky130_fd_pr__pfet_01v8_lvt l=1 w=120 nf=20 m=1
XM3 out vcp net0 VDD sky130_fd_pr__pfet_01v8_lvt l=1 w=40 nf=8 m=1
XM4 out ibias VSS VSS sky130_fd_pr__nfet_01v8 l=4 w=8 nf=2 m=1
XMB1 ibias ibias VSS VSS sky130_fd_pr__nfet_01v8 l=4 w=4 nf=1 m=1
XMB2 vbp ibias VSS VSS sky130_fd_pr__nfet_01v8 l=4 w=8 nf=2 m=1
XMB3 vbp vbp VDD VDD sky130_fd_pr__pfet_01v8_lvt l=1 w=12 nf=2 m=1
XMB4 vcp ibias VSS VSS sky130_fd_pr__nfet_01v8 l=4 w=4 nf=1 m=1
XMB5 vcp vcp VDD VDD sky130_fd_pr__pfet_01v8_lvt l=1.5 w=1 nf=1 m=1
XMR1 vref vbp VDD VDD sky130_fd_pr__pfet_01v8_lvt l=1 w=12 nf=2 m=1
XMR2 vref vref VSS VSS sky130_fd_pr__nfet_01v8 l=0.4 w=24 nf=4 m=1
RF out in 10MegΩ
.ends charge_sensitive_amplifier
