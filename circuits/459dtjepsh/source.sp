
.subckt dut VDD VSS Vinp Vinn Voutp Voutn Iref Vocm
CCMN Vcms Voutn 100f
CCMP Voutp Vcms 100f
CCN net2 Voutn 0.7p
CCP net3 Voutp 0.7p
RCMN Vcms Voutn 100k
RCMP Voutp Vcms 100k
RZN net1 net2 0.6k
RZP net11 net3 0.6k
XCMDIO net5 net5 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=16 nf=4 m=1
XCMMIRROR Vcmfb net5 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=18 nf=8 m=1
XCMNDIO Vcmfb Vcmfb VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=2 nf=1 m=1
XCMREF net5 Vocm net8 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=20 nf=5 m=1
XCMSENSE Vcmfb Vcms net8 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=20 nf=5 m=1
XCMTAIL net8 Iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=16 nf=4 m=1
XINN net10 Vinn net4 VSS sky130_fd_pr__nfet_01v8_lvt l=1 w=192 nf=48 m=1
XINP net6 Vinp net4 VSS sky130_fd_pr__nfet_01v8_lvt l=1 w=192 nf=48 m=1
XLOAD_N Voutn Vbpout VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=120 nf=30 m=1
XLOAD_P Voutp Vbpout VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=120 nf=30 m=1
XNBP Vbp Iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=16 nf=4 m=1
XNCASN net1 Vcn net9 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=4 nf=1 m=1
XNCASP net11 Vcn net7 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=4 nf=1 m=1
XNCDIO Vcn Vcn net12 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=4 nf=1 m=1
XNCLOAD Vcn Vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=16 nf=4 m=1
XNCSOURCE net12 Iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=8 nf=2 m=1
XOBIASN Vbpout Iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=16 nf=4 m=1
XOBIASP Vbpout Vbpout VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=12 nf=3 m=1
XPBP Vbp Vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=32 nf=8 m=1
XPCASN net1 Vpc net10 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=24 nf=6 m=1
XPCASP net11 Vpc net6 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=24 nf=6 m=1
XPCBIAS Vpc Iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=8 nf=2 m=1
XPCDIO Vpc Vpc net0 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=24 nf=6 m=1
XPCSOURCE net0 Vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=16 nf=4 m=1
XREF Iref Iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=16 nf=4 m=1
XSECOND_N Voutn net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=64 nf=16 m=1
XSECOND_P Voutp net11 VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=64 nf=16 m=1
XSINKN net9 Vcmfb VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=8 nf=2 m=1
XSINKP net7 Vcmfb VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=8 nf=2 m=1
XSOURCEN1 net10 Vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=248 nf=62 m=1
XSOURCEN2 net10 Vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=248 nf=62 m=1
XSOURCEP1 net6 Vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=248 nf=62 m=1
XSOURCEP2 net6 Vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=248 nf=62 m=1
XTAIL1 net4 Iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=160 nf=40 m=1
XTAIL2 net4 Iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=160 nf=40 m=1
XTAIL3 net4 Iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=160 nf=40 m=1
.ends dut
