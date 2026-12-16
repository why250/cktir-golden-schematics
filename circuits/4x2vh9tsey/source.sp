
.subckt dut VDD VSS IREF IN OUT
CIR IREF VSS 80p
CLS net8 IN 2p
CNGB net7 VSS 55f
COUT OUT VSS 25f
CPB VDD net4 100p
CSN net0 VSS 2p
XM1 OUT net6 IN VSS sky130_fd_pr__nfet_01v8 l=0.18 w=34 nf=8 m=1
XMB net6 net8 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=32 nf=8 m=1
XMDX net4 net4 net3 VDD sky130_fd_pr__pfet_01v8 l=0.6 w=7.2 nf=2 m=1
XMLS net8 net8 IN VSS sky130_fd_pr__nfet_01v8 l=0.25 w=64 nf=8 m=1
XMN3 net4 IREF VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=20 nf=4 m=1
XMPL net6 net4 net5 VDD sky130_fd_pr__pfet_01v8 l=0.6 w=4.6 nf=1 m=1
XMPLS net8 net4 net2 VDD sky130_fd_pr__pfet_01v8 l=0.6 w=1.44 nf=1 m=1
XMPX OUT net4 net1 VDD sky130_fd_pr__pfet_01v8 l=0.6 w=67 nf=12 m=1
XMREF IREF IREF VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=40 nf=8 m=1
XMSK IN IREF VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=72 nf=12 m=1
RD OUT VSS 3460
RGD VDD net3 8k
RGL VDD net5 12.5k
RGS VDD net2 40k
RGX VDD net1 833
RLB VDD net6 15k
RSN IN net0 800
RZ net6 net7 1.2k
.ends dut
