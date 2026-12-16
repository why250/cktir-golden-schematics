
.subckt dut VDDL VDDH VSS Iin Vm Vref betaVOUT Vb VG VOUT Vn
C1 net18 VG 2p
C2 VSS VG 5p
C3 VOUT net5 2p
C4 net6 VOUT 2p
C5 net7 VG 2p
C6 VOUT VSS 100p
I1 VOUT VSS DC 100u
XM1 Iin Iin Vm VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM10 Vnc Vpc VDDH VDDH sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM11 net4 Vm VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM12 net16 net16 net4 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM13 Vb Vb VDDH VDDH sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM14 net16 net16 Vb VDDH sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM15 Vn Vn VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM16 net17 net17 Vn VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM17 net0 Vb VDDH VDDH sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM18 net17 net17 net0 VDDH sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM19 net8 Vb VDDH VDDH sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM2 Vm Vm VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM20 net12 Vref net8 VDDH sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM21 net13 betaVOUT net8 VDDH sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM22 net10 net9 VDDH VDDH sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM23 net11 net9 VDDH VDDH sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM24 net9 Vpc net10 VDDH sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM25 VG Vpc net11 VDDH sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM26 net12 Vn VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM27 net9 Vnc net12 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM28 net13 Vn VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM29 VG Vnc net13 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM3 net2 Vm VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM30 net18 net5 VDDH VDDH sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM31 net18 net6 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM32 net5 net5 VDDH VDDH sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM33 net6 net6 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM34 net7 net7 VDDH VDDH sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM35 VDDL VG VOUT VSS sky130_fd_pr__nfet_01v8 l=0.18 w=600 nf=60 m=1
XM36 net5 net5 net1 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM37 net1 net1 net6 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM4 net14 net14 net2 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM5 net14 net14 Vpc VDDH sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM6 Vpc Vpc VDDH VDDH sky130_fd_pr__pfet_01v8 l=0.5 w=16 nf=4 m=1
XM7 net3 net3 VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM8 net15 net15 net3 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XM9 Vnc Vnc net15 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
R2 VOUT betaVOUT 50k
R3 betaVOUT VSS 50k
.ends dut
