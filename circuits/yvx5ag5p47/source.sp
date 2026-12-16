
.subckt CDAC VDD VSS Vrefp Vrefn Vcomp Vcomn CLKN5 CLKN4 CLKN3 CLKN2 CLKN1 CLKN0 CLKP5 CLKP4 CLKP3
+ CLKP2 CLKP1 CLKP0
C10 net8 Vcomp 40f
C11 net0 Vcomp 20f
C12 Vcomn net1 640f
C13 Vcomn net2 320f
C14 Vcomn net3 160f
C15 Vcomn net4 80f
C16 Vcomn net5 40f
C17 Vcomn net6 20f
C6 net7 Vcomp 640f
C7 net9 Vcomp 320f
C8 net10 Vcomp 160f
C9 net11 Vcomp 80f
CDUMN Vcomn Vrefp 20f
CDUMP Vrefp Vcomp 20f
XM25 net7 CLKP5 Vrefp VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XM26 net7 CLKP5 Vrefn VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM27 net9 CLKP4 Vrefp VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XM28 net9 CLKP4 Vrefn VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM29 net10 CLKP3 Vrefp VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XM30 net10 CLKP3 Vrefn VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM31 net11 CLKP2 Vrefp VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XM32 net11 CLKP2 Vrefn VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM33 net8 CLKP1 Vrefp VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XM34 net8 CLKP1 Vrefn VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM35 net1 CLKN5 Vrefp VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XM36 net1 CLKN5 Vrefn VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM37 net2 CLKN4 Vrefp VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XM38 net2 CLKN4 Vrefn VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM39 net3 CLKN3 Vrefp VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XM40 net3 CLKN3 Vrefn VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM41 net4 CLKN2 Vrefp VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XM42 net4 CLKN2 Vrefn VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM43 net5 CLKN1 Vrefp VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XM44 net5 CLKN1 Vrefn VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM45 net6 CLKN0 Vrefp VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XM46 net6 CLKN0 Vrefn VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM47 net0 CLKP0 Vrefp VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XM48 net0 CLKP0 Vrefn VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
.ends CDAC
