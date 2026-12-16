
.subckt dut VDD VSS Vinp Vinn Voutp Voutn Iref Vocm
CCMN net4 Voutn 100f
CCMP net4 Voutp 100f
CCN Voutn net0 0.91p
CCP Voutp net3 0.91p
RCMN net4 Voutn 100k
RCMP net4 Voutp 100k
RZN net0 net12 0.5k
RZP net3 net7 0.5k
XCMDIO net8 net8 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=16 nf=4 m=1
XCMMIRROR vcmfb net8 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=18 nf=8 m=1
XCMNDIO vcmfb vcmfb VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=2 nf=1 m=1
XCMREF net8 Vocm net1 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=20 nf=5 m=1
XCMSENSE vcmfb net4 net1 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=20 nf=5 m=1
XCMTAIL net1 Iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=16 nf=4 m=1
XINN net2 Vinn net11 VSS sky130_fd_pr__nfet_01v8_lvt l=1 w=192 nf=48 m=1
XINP net5 Vinp net11 VSS sky130_fd_pr__nfet_01v8_lvt l=1 w=192 nf=48 m=1
XLOAD_N Voutn vbpout VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=120 nf=30 m=1
XLOAD_N2 Voutn vbpout VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=36 nf=9 m=1
XLOAD_P Voutp vbpout VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=120 nf=30 m=1
XLOAD_P2 Voutp vbpout VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=36 nf=9 m=1
XNBP vbp Iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=16 nf=4 m=1
XNCASN net12 vcn net6 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=4 nf=1 m=1
XNCASP net7 vcn net13 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=4 nf=1 m=1
XNCDIO vcn vcn net10 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=4 nf=1 m=1
XNCLOAD vcn vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=16 nf=4 m=1
XNCSOURCE net10 Iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=8 nf=2 m=1
XOBIASN vbpout Iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=16 nf=4 m=1
XOBIASP vbpout vbpout VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=12 nf=3 m=1
XPBP vbp vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=32 nf=8 m=1
XPCASN net12 vpc net2 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=24 nf=6 m=1
XPCASP net7 vpc net5 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=24 nf=6 m=1
XPCBIAS vpc Iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=8 nf=2 m=1
XPCDIO vpc vpc net9 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=24 nf=6 m=1
XPCSOURCE net9 vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=16 nf=4 m=1
XREF Iref Iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=16 nf=4 m=1
XSECOND_N Voutn net12 VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=84 nf=21 m=1
XSECOND_P Voutp net7 VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=84 nf=21 m=1
XSINKN net6 vcmfb VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=8 nf=2 m=1
XSINKP net13 vcmfb VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=8 nf=2 m=1
XSOURCEN1 net2 vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=300 nf=75 m=1
XSOURCEN2 net2 vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=300 nf=75 m=1
XSOURCEP1 net5 vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=300 nf=75 m=1
XSOURCEP2 net5 vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=300 nf=75 m=1
XTAIL1 net11 Iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=160 nf=40 m=1
XTAIL2 net11 Iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=160 nf=40 m=1
XTAIL3 net11 Iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=160 nf=40 m=1
XTAIL4 net11 Iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=104 nf=26 m=1
.ends dut
