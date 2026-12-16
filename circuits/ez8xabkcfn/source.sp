
.subckt current_starved_ring_vco VDD VSS vctrl vout
CS1 net9 VSS 30fF
CS2 net2 VSS 30fF
CS3 net6 VSS 30fF
CS4 net1 VSS 30fF
CS5 n5 VSS 30fF
XMBN1 net4 n5 VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=1 m=1
XMBN2 vout net4 VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=4 nf=1 m=1
XMBP1 net4 n5 VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=4 nf=1 m=1
XMBP2 vout net4 VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=8 nf=2 m=1
XMNDIO ndio ndio VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XMNI1 net9 n5 net10 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1.6 nf=1 m=1
XMNI2 net2 net9 net11 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1.6 nf=1 m=1
XMNI3 net6 net2 net0 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1.6 nf=1 m=1
XMNI4 net1 net6 net13 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1.6 nf=1 m=1
XMNI5 n5 net1 net8 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1.6 nf=1 m=1
XMNS1 net10 ndio VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XMNS2 net11 ndio VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XMNS3 net0 ndio VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XMNS4 net13 ndio VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XMNS5 net8 ndio VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
XMPDIO pdio pdio VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XMPI1 net9 n5 net7 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=3 nf=1 m=1
XMPI2 net2 net9 net14 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=3 nf=1 m=1
XMPI3 net6 net2 net12 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=3 nf=1 m=1
XMPI4 net1 net6 net5 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=3 nf=1 m=1
XMPI5 n5 net1 net15 VDD sky130_fd_pr__pfet_01v8 l=0.15 w=3 nf=1 m=1
XMPS1 net7 pdio VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XMPS2 net14 pdio VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XMPS3 net12 pdio VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XMPS4 net5 pdio VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XMPS5 net15 pdio VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XMPSRC ndio pdio VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=32 nf=8 m=1
XMVIN pdio vctrl net3 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=16 nf=4 m=1
RDEG net3 VSS 47kΩ
.ends current_starved_ring_vco
