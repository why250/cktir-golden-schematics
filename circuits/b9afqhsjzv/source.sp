
.subckt dut VDD VSS GND Vout+ VBP2 VBN2 Vout- VBN1 VBP1 VCM Vin+ Vin- PHIA PHIA_bar
.model ideal_switch SW(RON=1 ROFF=1e12 VT=0.5 VH=0)
C1 VDDP VSSP 20p
C2 VDDP net17 4p
C3 VSSP net19 4p
C4 VDDN net20 4p
C5 VSSN net18 4p
C6 net27 Vin- 4p
C7 Vin+ net26 4p
C8 net28 Vin+ 4p
CB1 Vin- net25 4p
CRES VDDN VSSN 20p
I1 VDD net8 DC 20u
XM1 net22 net26 Vin- GND sky130_fd_pr__nfet_01v8 l=0.25 w=32 nf=8 m=1
XM10 net1 net8 GND GND sky130_fd_pr__nfet_01v8 l=0.25 w=12 nf=3 m=1
XM11 net3 net10 VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=24 nf=6 m=1
XM12 VBN2 VBN2 GND GND sky130_fd_pr__nfet_01v8 l=0.25 w=12 nf=3 m=1
XM13 net0 net0 VCM VDD sky130_fd_pr__pfet_01v8 l=0.25 w=24 nf=6 m=1
XM14 net0 net8 GND GND sky130_fd_pr__nfet_01v8 l=0.25 w=12 nf=3 m=1
XM15 net9 net9 VCM GND sky130_fd_pr__nfet_01v8 l=0.25 w=12 nf=3 m=1
XM16 net9 net10 VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=24 nf=6 m=1
XM17 VBP1 VBP1 VCM VDD sky130_fd_pr__pfet_01v8 l=0.25 w=24 nf=6 m=1
XM18 VBP1 net8 GND GND sky130_fd_pr__nfet_01v8 l=0.25 w=12 nf=3 m=1
XM19 VBN1 VBN1 VCM GND sky130_fd_pr__nfet_01v8 l=0.25 w=12 nf=3 m=1
XM2 net21 net25 Vin+ GND sky130_fd_pr__nfet_01v8 l=0.25 w=32 nf=8 m=1
XM20 VBN1 net10 VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=24 nf=6 m=1
XM21 net11 net11 net0 GND sky130_fd_pr__nfet_01v8 l=0.25 w=12 nf=3 m=1
XM22 net0 net8 GND GND sky130_fd_pr__nfet_01v8 l=0.25 w=12 nf=3 m=1
XM23 net2 net11 net12 GND sky130_fd_pr__nfet_01v8 l=0.25 w=12 nf=3 m=1
XM24 net12 net8 GND GND sky130_fd_pr__nfet_01v8 l=0.25 w=12 nf=3 m=1
XM25 net13 net10 VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=24 nf=6 m=1
XM26 net11 net2 net13 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=24 nf=6 m=1
XM27 net2 net2 net9 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=24 nf=6 m=1
XM28 net9 net10 VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=24 nf=6 m=1
XM29 net15 net8 GND GND sky130_fd_pr__nfet_01v8 l=0.25 w=12 nf=3 m=1
XM3 net23 net28 Vin- VDD sky130_fd_pr__pfet_01v8 l=0.25 w=64 nf=16 m=1
XM30 net10 net11 net15 GND sky130_fd_pr__nfet_01v8 l=0.25 w=12 nf=3 m=1
XM31 net10 net2 net14 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=24 nf=6 m=1
XM32 net14 net10 VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=24 nf=6 m=1
XM33 VBN2 net2 net3 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=24 nf=6 m=1
XM34 VBP2 net11 net1 GND sky130_fd_pr__nfet_01v8 l=0.25 w=12 nf=3 m=1
XM35 net8 net11 net16 GND sky130_fd_pr__nfet_01v8 l=0.25 w=12 nf=3 m=1
XM36 net16 net8 GND GND sky130_fd_pr__nfet_01v8 l=0.25 w=12 nf=3 m=1
XM4 net24 net27 Vin+ VDD sky130_fd_pr__pfet_01v8 l=0.25 w=64 nf=16 m=1
XM5 Vout+ net17 net4 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=48 nf=12 m=1
XM6 Vout- net20 net7 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=48 nf=12 m=1
XM7 Vout+ net19 net5 GND sky130_fd_pr__nfet_01v8 l=0.25 w=24 nf=6 m=1
XM8 Vout- net18 net6 GND sky130_fd_pr__nfet_01v8 l=0.25 w=24 nf=6 m=1
XM9 VBP2 VBP2 VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=24 nf=6 m=1
S1 VDDP net21 PHIA GND ideal_switch
S10 net19 VBN2 PHIA_bar GND ideal_switch
S11 VDDN VDD PHIA_bar GND ideal_switch
S12 VDDP VDD PHIA_bar GND ideal_switch
S13 VSSN VSS PHIA_bar GND ideal_switch
S14 VSSP VSS PHIA_bar GND ideal_switch
S15 net20 VBP2 PHIA_bar GND ideal_switch
S16 net18 VBN2 PHIA_bar GND ideal_switch
S17 net25 VBN1 PHIA_bar GND ideal_switch
S18 net26 VBN1 PHIA_bar GND ideal_switch
S19 net27 VBP1 PHIA_bar GND ideal_switch
S2 VDDN net22 PHIA GND ideal_switch
S20 net28 VBP1 PHIA_bar GND ideal_switch
S21 Vin- VCM PHIA_bar GND ideal_switch
S22 Vin+ VCM PHIA_bar GND ideal_switch
S3 VSSN net23 PHIA GND ideal_switch
S4 VSSP net24 PHIA GND ideal_switch
S5 VDDN net4 PHIA GND ideal_switch
S6 VDDP net7 PHIA GND ideal_switch
S7 VSSP net6 PHIA GND ideal_switch
S8 VSSN net5 PHIA GND ideal_switch
S9 net17 VBP2 PHIA_bar GND ideal_switch
.ends dut
