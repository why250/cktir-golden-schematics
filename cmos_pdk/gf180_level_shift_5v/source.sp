* CktIR generated SPICE netlist for gf180_level_shift_5v

.subckt gf180_level_shift_5v in_n in_p out
  M8 #net1 in_p vss__split_7 vss__split_7 nfet_05v0 w=4.0u l=0.6u m=2 sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M10 #net1 S1_N__split_9 vdd vdd pfet_05v0 w=1.0u l=0.5u m=2 sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M2 out S2_N__split_10 vdd vdd pfet_05v0 w=2.0u l=0.5u m=4 sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M9 S1_N__split_9 #net1 vdd vdd pfet_05v0 w=1.0u l=0.5u m=2 sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M4 S2_N__split_10 S1_N__split_9 vdd vdd pfet_05v0 w=2.0u l=0.5u m=2 sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M1 S1_N__split_9 in_n vss__split_7 vss__split_7 nfet_05v0 w=4.0u l=0.6u m=2 sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M3 S2_N__split_10 S1_N__split_9 vss__split_7 vss__split_7 nfet_05v0 w=1.0u l=0.6u m=2 sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M5 out S2_N__split_10 vss__split_7 vss__split_7 nfet_05v0 w=1.0u l=0.6u m=4 sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
.ends gf180_level_shift_5v

* Standalone module .subckt (instantiate inside a testbench to simulate)
