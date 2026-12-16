
.subckt telescopic_cascode_ota VDD VSS vinp vinn voutn voutp iref vocm
CCN Vctrl net12 390fF
CCP Vctrl net0 390fF
CSN voutcm voutn 150fF
CSP voutp voutcm 150fF
XMCML net8 net8 VDD VDD sky130_fd_pr__pfet_01v8 l=0.7 w=7.68 nf=1 m=1
XMCMLO Vctrl net8 VDD VDD sky130_fd_pr__pfet_01v8 l=0.7 w=7.68 nf=1 m=1
XMCMR Vctrl vocm net9 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=4.8 nf=1 m=1
XMCMS net8 voutcm net9 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=4.8 nf=1 m=1
XMCMT net9 iref VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=9.6 nf=1 m=1
XMD1 vcn vcn net1 VSS sky130_fd_pr__nfet_01v8 l=0.7 w=4.28 nf=1 m=1
XMDP1 vbpc vbpc net4 net4 sky130_fd_pr__pfet_01v8 l=0.35 w=8.32 nf=1 m=1
XMINN net3 vinn net5 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=81.6 nf=6 m=1
XMINP net7 vinp net5 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=81.6 nf=6 m=1
XMNCN voutp vcn net3 VSS sky130_fd_pr__nfet_01v8 l=0.7 w=36.4 nf=2 m=1
XMNCP voutn vcn net7 VSS sky130_fd_pr__nfet_01v8 l=0.7 w=36.4 nf=2 m=1
XMPB2 vcn net11 VDD VDD sky130_fd_pr__pfet_01v8 l=0.7 w=16 nf=1 m=1
XMPCN voutn vbpc net6 net6 sky130_fd_pr__pfet_01v8 l=0.35 w=70.72 nf=4 m=1
XMPCP voutp vbpc net10 net10 sky130_fd_pr__pfet_01v8 l=0.35 w=70.72 nf=4 m=1
XMPM net11 net11 VDD VDD sky130_fd_pr__pfet_01v8 l=0.7 w=19.2 nf=1 m=1
XMPTN net6 Vctrl VDD VDD sky130_fd_pr__pfet_01v8 l=0.7 w=130.56 nf=8 m=1
XMPTP net10 Vctrl VDD VDD sky130_fd_pr__pfet_01v8 l=0.7 w=130.56 nf=8 m=1
XMR1 VDD vocm net2 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=9.6 nf=1 m=1
XMREF iref iref VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=48 nf=4 m=1
XMT1 net2 iref VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=19.2 nf=2 m=1
XMT4 vbpc iref VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=9.6 nf=1 m=1
XMT5 net11 iref VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=11.52 nf=1 m=1
XMTAIL net5 iref VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=163.2 nf=12 m=1
R1 net1 net2 20kΩ
RB2 VDD net4 24kΩ
RSN voutn voutcm 4.7MegΩ
RSP voutcm voutp 4.7MegΩ
RZN net12 voutn 3kΩ
RZP net0 voutp 3kΩ
.ends telescopic_cascode_ota
