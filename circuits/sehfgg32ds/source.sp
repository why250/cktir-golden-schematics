
.subckt fvf_ldo VDD VSS vout vref ibias
Cc net4 net1 10pF
XM1 net5 net0 vout VDD sky130_fd_pr__pfet_01v8_lvt l=1 w=8 nf=2 m=1
XM2 net0 net0 vref VDD sky130_fd_pr__pfet_01v8_lvt l=1 w=8 nf=2 m=1
XMb ibias ibias VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=2 nf=1 m=1
XMb1 net5 ibias VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=2 nf=1 m=2
XMb2 net0 ibias VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=2 nf=1 m=1
XMb3 net3 ibias VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=2 nf=1 m=1
XMc net1 net2 net5 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=4 nf=1 m=1
XMnc net2 net2 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=0.5 nf=1 m=1
XMP vout net1 VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=100 nf=20 m=1
XMp3 net3 net3 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=48 nf=12 m=1
XMp4 net1 net3 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=48 nf=12 m=1
XMp5 net2 net3 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=48 nf=12 m=1
Rz vout net4 25kΩ
.ends fvf_ldo
