
.subckt sampling_feedback_ota VDD VSS vinp voutp vinn voutn iref vocm
CCMN Vcms voutn 100fF
CCMP voutp Vcms 100fF
CCN voutn net0 0.64pF
CCP net4 voutp 0.64pF
XMCMDIO net3 net3 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=16 nf=4 m=1
XMCMMIRROR vcmfb net3 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=18 nf=8 m=1
XMCMNDIO vcmfb vcmfb VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=2 nf=1 m=1
XMCMREF net3 vocm net8 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=20 nf=5 m=1
XMCMSENSE vcmfb Vcms net8 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=20 nf=5 m=1
XMCMTAIL net8 iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=16 nf=4 m=1
XMINN net10 vinn net12 VSS sky130_fd_pr__nfet_01v8_lvt l=1 w=192 nf=48 m=1
XMINP net5 vinp net12 VSS sky130_fd_pr__nfet_01v8_lvt l=1 w=192 nf=48 m=1
XMLOAD_N voutn vbpout VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=120 nf=30 m=1
XMLOAD_P voutp vbpout VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=120 nf=30 m=1
XMNBP vbp iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=16 nf=4 m=1
XMNCASN net2 vcn net7 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=4 nf=1 m=1
XMNCASP net6 vcn net1 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=4 nf=1 m=1
XMNCDIO vcn vcn net11 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=4 nf=1 m=1
XMNCLOAD vcn vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=16 nf=4 m=1
XMNCSOURCE net11 iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=8 nf=2 m=1
XMOBIASN vbpout iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=16 nf=4 m=1
XMOBIASP vbpout vbpout VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=12 nf=3 m=1
XMPBP vbp vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=32 nf=8 m=1
XMPCASN net2 vpc net10 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=24 nf=6 m=1
XMPCASP net6 vpc net5 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=24 nf=6 m=1
XMPCBIAS vpc iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=8 nf=2 m=1
XMPCDIO vpc vpc net9 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=24 nf=6 m=1
XMPCSOURCE net9 vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=16 nf=4 m=1
XMREF iref iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=16 nf=4 m=1
XMSECOND_N voutn net2 VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=64 nf=16 m=1
XMSECOND_P voutp net6 VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=64 nf=16 m=1
XMSINKN net7 vcmfb VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=8 nf=2 m=1
XMSINKP net1 vcmfb VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=8 nf=2 m=1
XMSOURCEN1 net10 vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=312 nf=78 m=1
XMSOURCEN2 net10 vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=312 nf=78 m=1
XMSOURCEP1 net5 vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=312 nf=78 m=1
XMSOURCEP2 net5 vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=312 nf=78 m=1
XMTAIL1 net12 iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=160 nf=40 m=1
XMTAIL2 net12 iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=160 nf=40 m=1
XMTAIL3 net12 iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=160 nf=40 m=1
XMTAIL4 net12 iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=128 nf=32 m=1
RCMN voutn Vcms 100kΩ
RCMP Vcms voutp 100kΩ
RZN net0 net2 450Ω
RZP net6 net4 450Ω
.ends sampling_feedback_ota
