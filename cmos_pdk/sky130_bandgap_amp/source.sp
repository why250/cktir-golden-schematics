* CktIR generated SPICE netlist for sky130_bandgap_amp

.subckt sky130_bandgap_amp GND VDD va vb vg vo vx
  V1 VDD GND DC 1.8
  V2 #net1 GND DC 488m ac 0
  M5 GND vo VDD N_SCH_1 sky130_fd_pr__pfet_01v8 w=1 l=0.15 m=3 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  V3 #net2 #net1 DC 18m ac 1m
  V4 #net1 #net3 DC 18m ac 1m
  M4 vo vg__split_7 VDD__split_9 VDD__split_9 sky130_fd_pr__pfet_01v8_lvt w=23.529 l=1 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M2 vo vb__split_11 vx__split_8 vx__split_8 sky130_fd_pr__nfet_01v8_lvt w='4.135*2.914825' l=1 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M6 #net4 vo VDD VDD sky130_fd_pr__pfet_01v8_lvt w=19.774 l=1 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M1 vg__split_7 va__split_10 vx__split_8 vx__split_8 sky130_fd_pr__nfet_01v8_lvt w=4.135 l=1 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M7 #net4 #net4 GND GND sky130_fd_pr__nfet_01v8_lvt w=4.135 l=1 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M3 vg__split_7 vg__split_7 VDD__split_9 VDD__split_9 sky130_fd_pr__pfet_01v8_lvt w=23.529 l=1 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M8 vx__split_8 #net4 GND GND sky130_fd_pr__nfet_01v8_lvt w=4.135 l=1 m=2 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
.ends sky130_bandgap_amp

* Standalone module .subckt (instantiate inside a testbench to simulate)
