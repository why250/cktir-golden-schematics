
.subckt ahuja_ota VDD VSS iref vinn vinp vout
CBB vbp VDD 2pF
CBN vcn VSS 2pF
CBP vcp VDD 5pF
CC vout net3 3.3pF
XM1 net0 vinn net2 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=10 nf=2 m=1
XM2 net3 vinp net2 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=10 nf=2 m=1
XM3 net0 vbp VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=128 nf=16 m=1
XM3C g1 vcp net0 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=110 nf=14 m=1
XM4 net3 vbp VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=128 nf=16 m=1
XM4C net6 vcp net3 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=110 nf=14 m=1
XM5 net4 g1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=30 nf=5 m=1
XM5C g1 vcn net4 VSS sky130_fd_pr__nfet_01v8 l=0.35 w=18 nf=3 m=1
XM6 net5 g1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=30 nf=5 m=1
XM6C net6 vcn net5 VSS sky130_fd_pr__nfet_01v8 l=0.35 w=18 nf=3 m=1
XM8 vout net6 VSS VSS sky130_fd_pr__nfet_01v8 l=0.3 w=54 nf=6 m=1
XM9 vout vbp VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=384 nf=48 m=1
XMB1 iref iref VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=24 nf=4 m=1
XMBC vbp vbp VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=4 m=1
XMBN net1 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.35 w=5.2 nf=1 m=1
XMS1 vcp iref VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=12 nf=2 m=1
XMS2 vcn vbp VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=4 m=1
XMT net2 iref VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=14 nf=2 m=1
RCN vcn net1 10kΩ
RCP vbp vcp 10kΩ
.ends ahuja_ota
