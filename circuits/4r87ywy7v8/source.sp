
.subckt se3_nmc_opamp VDD VSS ibias vinn vinp vout
CM1 net2 net6 4pF
CM2 net4 net5 0.8pF
XM1 net3 vinn net0 VSS sky130_fd_pr__nfet_01v8_lvt l=0.5 w=8 nf=2 m=1
XM2 net6 vinp net0 VSS sky130_fd_pr__nfet_01v8_lvt l=0.5 w=8 nf=2 m=1
XM3 net3 net3 VDD VDD sky130_fd_pr__pfet_01v8_lvt l=1 w=4 nf=1 m=1
XM4 net6 net3 VDD VDD sky130_fd_pr__pfet_01v8_lvt l=1 w=4 nf=1 m=1
XMA2 net1 net6 VDD VDD sky130_fd_pr__pfet_01v8_lvt l=1 w=8 nf=2 m=1
XMA3 vout net5 VDD VDD sky130_fd_pr__pfet_01v8_lvt l=0.5 w=60 nf=15 m=1
XMB0 ibias ibias VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=12.8 nf=4 m=1
XMB1 bp ibias VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=12.8 nf=4 m=1
XMB2 bp bp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=8 nf=2 m=1
XMD2 net1 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=4 nf=1 m=1
XMN2 net5 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=4 nf=1 m=1
XMP2 net5 bp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=16 nf=4 m=1
XMS3 vout ibias VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=192 nf=60 m=1
XMTAIL net0 ibias VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=25.6 nf=8 m=1
RM1 vout net2 1kΩ
RM2 vout net4 4kΩ
.ends se3_nmc_opamp
