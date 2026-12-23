* CktIR generated SPICE netlist for gf180_analog_switch

.subckt gf180_analog_switch avdd avss dvdd dvss enable in out
  M3 in #net3 out avss nfet_05v0 w=6.0u l=0.60u m=4 sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M4 out #net1 in avdd pfet_05v0 w=6.0u l=0.50u m=4 sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
.ends gf180_analog_switch

* Standalone module .subckt (instantiate inside a testbench to simulate)
