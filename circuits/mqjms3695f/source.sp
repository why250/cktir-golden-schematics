
.subckt differential_lna VDD VSS voutn voutp vcas vinp vinn vbias
CD1 VDD voutn 770fF
CD2 VDD voutp 770fF
CI1 net0 vinp 20pF
CI2 vinn net6 20pF
ITAIL net12 VSS DC 4mA
LD1 VDD net5 4nH
LD2 VDD net7 4nH
LG1 net11 net0 7nH
LG2 net6 net2 7nH
LS1 net14 net1 1nH
LS2 net13 net4 1nH
XM1 net10 net3 net14 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=400 nf=80 m=1
XM2 net8 net9 net13 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=400 nf=80 m=1
XM3 voutn vcas net10 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=400 nf=80 m=1
XM4 voutp vcas net8 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=400 nf=80 m=1
RB1 vbias net0 10kΩ
RB2 vbias net6 10kΩ
RLD1 net5 voutn 6.16Ω
RLD2 net7 voutp 6.16Ω
RLG1 net3 net11 10.78Ω
RLG2 net2 net9 10.78Ω
RLS1 net1 net12 1.54Ω
RLS2 net4 net12 1.54Ω
.ends differential_lna
