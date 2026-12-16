
.subckt dut VDD VSS PHIA PHIB VIN OUT VREF
CC VIN OUT 10p
CS X VREF 0.2p
XA OUT PHIA X VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XAN AN PHIA VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XAP OUT AN X VDD sky130_fd_pr__pfet_01v8 l=0.15 w=2 nf=1 m=1
XAPN AN PHIA VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=2 nf=1 m=1
XB X PHIB VREF VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XBN BN PHIB VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XBP X BN VREF VDD sky130_fd_pr__pfet_01v8 l=0.15 w=2 nf=1 m=1
XBPN BN PHIB VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=2 nf=1 m=1
.ends dut
