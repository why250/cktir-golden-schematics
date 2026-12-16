
.subckt dut VSS VRF+ VRF- Vout1 Vout2 VLO VLOB
XM1 Vout1 VLO VRF+ VSS sky130_fd_pr__nfet_01v8 l=0.15 w=12 nf=4 m=1
XM2 Vout2 VLOB VRF+ VSS sky130_fd_pr__nfet_01v8 l=0.15 w=12 nf=4 m=1
XM3 Vout1 VLOB VRF- VSS sky130_fd_pr__nfet_01v8 l=0.15 w=12 nf=4 m=1
XM4 Vout2 VLO VRF- VSS sky130_fd_pr__nfet_01v8 l=0.15 w=12 nf=4 m=1
RL1 VSS Vout1 1k
RL2 Vout2 VSS 1k
.ends dut
