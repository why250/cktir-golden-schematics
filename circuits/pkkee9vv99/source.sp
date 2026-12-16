
.subckt dut VDD VSS B0 B1 B2 B3 B4 VOUT
XCOUT VOUT VSS sky130_fd_pr__cap_mim_m3_1 w=10 l=6 mf=1
XR0 VOUT net4 VSS sky130_fd_pr__res_xhigh_po w=0.75 l=11.5 mult=1
XR1 VOUT net1 VSS sky130_fd_pr__res_xhigh_po w=0.75 l=11.5 mult=2 m=2
XR2 VOUT net2 VSS sky130_fd_pr__res_xhigh_po w=0.75 l=11.5 mult=4 m=4
XR3 VOUT net5 VSS sky130_fd_pr__res_xhigh_po w=0.75 l=11.5 mult=8 m=8
XR4 VOUT net0 VSS sky130_fd_pr__res_xhigh_po w=0.75 l=11.5 mult=16 m=16
XRT VOUT net3 VSS sky130_fd_pr__res_xhigh_po w=0.75 l=11.5 mult=1
XIN0 nb0 B0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XIN1 nb1 B1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=1 m=1
XIN2 nb2 B2 VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=4 nf=1 m=1
XIN3 nb3 B3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=8 nf=2 m=1
XIN4 nb4 B4 VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=16 nf=4 m=1
XIP0 nb0 B0 VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=4 nf=1 m=1
XIP1 nb1 B1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=8 nf=2 m=1
XIP2 nb2 B2 VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=16 nf=4 m=1
XIP3 nb3 B3 VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=32 nf=8 m=1
XIP4 nb4 B4 VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=64 nf=16 m=1
XSN0 net4 nb0 VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=3 nf=1 m=1
XSN1 net1 nb1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=3 nf=1 m=2
XSN2 net2 nb2 VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=3 nf=1 m=4
XSN3 net5 nb3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=3 nf=1 m=8
XSN4 net0 nb4 VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=3 nf=1 m=16
XSNT net3 VDD VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=3 nf=1 m=1
XSP0 net4 nb0 VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=9 nf=3 m=1
XSP1 net1 nb1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=9 nf=3 m=2
XSP2 net2 nb2 VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=9 nf=3 m=4
XSP3 net5 nb3 VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=9 nf=3 m=8
XSP4 net0 nb4 VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=9 nf=3 m=16
.ends dut
