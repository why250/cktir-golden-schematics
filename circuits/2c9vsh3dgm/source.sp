
.subckt classab_output_amp VDD VSS vinn vinp vbn vbp vout
Cc1 vout net1 1.3pF
Cc2 vout net2 1.3pF
XM1 net4 vinn net3 VSS sky130_fd_pr__nfet_01v8 l=2 w=16 nf=4 m=1
XM12 net0 net0 VDD VDD sky130_fd_pr__pfet_01v8_lvt l=0.5 w=16 nf=4 m=1
XM13 vgp vgp net0 net0 sky130_fd_pr__pfet_01v8_lvt l=0.5 w=16 nf=4 m=1
XM14 vgp vbn VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=16 nf=4 m=1
XM15 vgn vbp VDD VDD sky130_fd_pr__pfet_01v8_lvt l=2 w=32 nf=8 m=1
XM16 vgn vgn net5 VSS sky130_fd_pr__nfet_01v8_lvt l=0.5 w=4 nf=1 m=1
XM17 net5 net5 VSS VSS sky130_fd_pr__nfet_01v8_lvt l=0.5 w=4 nf=1 m=1
XM2 net1 vinp net3 VSS sky130_fd_pr__nfet_01v8 l=2 w=16 nf=4 m=1
XM3 net4 net4 VDD VDD sky130_fd_pr__pfet_01v8_lvt l=2 w=16 nf=4 m=1
XM4 net1 net4 VDD VDD sky130_fd_pr__pfet_01v8_lvt l=2 w=16 nf=4 m=1
XM5 net3 vbn VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=16 nf=4 m=1
XM6 net1 vbp VDD VDD sky130_fd_pr__pfet_01v8_lvt l=2 w=32 nf=8 m=1
XM7 net2 vbn VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=16 nf=4 m=1
XM8 net2 vgp net1 net1 sky130_fd_pr__pfet_01v8_lvt l=0.5 w=16 nf=4 m=1
XM9 net1 vgn net2 VSS sky130_fd_pr__nfet_01v8_lvt l=0.5 w=4 nf=1 m=1
XMN vout net2 VSS VSS sky130_fd_pr__nfet_01v8_lvt l=0.5 w=20 nf=4 m=1
XMP vout net1 VDD VDD sky130_fd_pr__pfet_01v8_lvt l=0.5 w=40 nf=8 m=1
.ends classab_output_amp
