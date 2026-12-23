* CktIR generated SPICE netlist for sky130_ota_5t

.subckt sky130_ota_5t Ib VDD VSS Vn Vout Vp
  M4 #net1 Vp node VSS sky130_fd_pr__nfet_01v8 w=20 l=0.5 nf=4 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M1 Vout #net1 VDD VDD sky130_fd_pr__pfet_01v8 w=2 l=1 nf=2 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M2 #net1 #net1 VDD VDD sky130_fd_pr__pfet_01v8 w=2 l=1 nf=2 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M3 Vout Vn node VSS sky130_fd_pr__nfet_01v8 w=20 l=0.5 nf=4 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M5 node Ib VSS__split_8 VSS sky130_fd_pr__nfet_01v8 w=2 l=1 nf=2 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M6 Ib Ib VSS__split_8 VSS sky130_fd_pr__nfet_01v8 w=2 l=1 nf=2 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M7 Vout VDD VDD VDD sky130_fd_pr__pfet_01v8 w=2 l=1 nf=2 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M8 node VSS VSS VSS sky130_fd_pr__nfet_01v8 w=20 l=0.5 nf=4 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M9 node VSS VSS VSS sky130_fd_pr__nfet_01v8 w=2 l=1 nf=2 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
.ends sky130_ota_5t

* Standalone module .subckt (instantiate inside a testbench to simulate)
