
.subckt cml_phase_interpolator VDD VSS vip vin vqp vqn von vop vcp vcn vbn
XM1 von vip net1 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=1 m=1
XM2 vop vin net1 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=1 m=1
XM3 von vqp net0 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=1 m=1
XM4 vop vqn net0 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=1 m=1
XM5 net1 vcp net2 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=4 nf=1 m=1
XM6 net0 vcn net3 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=4 nf=1 m=1
XM7 net2 vbn VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=1 m=1
XM8 net3 vbn VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=1 m=1
R1 VDD von 1kΩ
R2 VDD vop 1kΩ
RS net3 net2 1kΩ
.ends cml_phase_interpolator
