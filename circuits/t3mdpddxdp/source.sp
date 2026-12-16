
.subckt io_driver VDD VSS vsn vsp din pad
.model DIODE D(IS=1e-14 N=1)
CL pad VSS 10pF
D1 pad VDD DIODE
D2 VSS pad DIODE
XMN0 net2 gn VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=50 nf=8 m=2
XMN1 gp din net0 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=1 m=1
XMN1s net0 vsn VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=2 nf=1 m=1
XMN2 gn din VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=1 m=1
XMP0 net2 gp VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=50 nf=8 m=4
XMP1 gp din VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=4 nf=1 m=1
XMP2 gn din net1 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=4 nf=1 m=1
XMP2s net1 vsp VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=4 nf=1 m=1
Rs pad net2 20Ω
.ends io_driver
