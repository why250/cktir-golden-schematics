
.subckt fd3_nmc_opamp VDD VSS vinp voutn vinn voutp vcm ibias
CM1N o1p net8 4pF
CM1P net7 o1n 4pF
CM2N net6 net10 1.2pF
CM2P net11 net9 1.2pF
CS1 voutp net2 100fF
CS2 net2 voutn 100fF
XM1 o1n vinp net0 VSS sky130_fd_pr__nfet_01v8_lvt l=0.5 w=8 nf=2 m=1
XM2 o1p vinn net0 VSS sky130_fd_pr__nfet_01v8_lvt l=0.5 w=8 nf=2 m=1
XM3 o1n net1 VDD VDD sky130_fd_pr__pfet_01v8_lvt l=1 w=16 nf=4 m=1
XM4 o1p net1 VDD VDD sky130_fd_pr__pfet_01v8_lvt l=1 w=16 nf=4 m=1
XM5 voutp net9 VDD VDD sky130_fd_pr__pfet_01v8_lvt l=0.5 w=30 nf=8 m=1
XM6 voutn net6 VDD VDD sky130_fd_pr__pfet_01v8_lvt l=0.5 w=30 nf=8 m=1
XMA2 net6 o1n net3 VSS sky130_fd_pr__nfet_01v8_lvt l=0.5 w=8 nf=2 m=1
XMB0 ibias ibias VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=12.8 nf=4 m=1
XMB2 net9 o1p net3 VSS sky130_fd_pr__nfet_01v8_lvt l=0.5 w=8 nf=2 m=1
XME0 net4 ibias VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=25.6 nf=8 m=1
XME1 net5 vcm net4 VSS sky130_fd_pr__nfet_01v8_lvt l=1 w=8 nf=2 m=1
XME2 ce net2 net4 VSS sky130_fd_pr__nfet_01v8_lvt l=1 w=8 nf=2 m=1
XME3 net5 net5 VDD VDD sky130_fd_pr__pfet_01v8_lvt l=1 w=4 nf=1 m=1
XME4 ce ce VDD VDD sky130_fd_pr__pfet_01v8_lvt l=1 w=4 nf=1 m=1
XML2A net6 ce VDD VDD sky130_fd_pr__pfet_01v8_lvt l=1 w=4 nf=1 m=1
XML2B net9 ce VDD VDD sky130_fd_pr__pfet_01v8_lvt l=1 w=4 nf=1 m=1
XMS5 voutp ibias VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=192 nf=60 m=1
XMS6 voutn ibias VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=192 nf=60 m=1
XMT2 net3 ibias VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=25.6 nf=8 m=1
XMTAIL net0 ibias VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=25.6 nf=8 m=1
R1A net1 o1n 1MegΩ
R1B o1p net1 1MegΩ
RM1N net8 voutn 1kΩ
RM1P voutp net7 1kΩ
RM2N net10 voutn 4kΩ
RM2P voutp net11 4kΩ
RS1 voutp net2 2MegΩ
RS2 net2 voutn 2MegΩ
.ends fd3_nmc_opamp
