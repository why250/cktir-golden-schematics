* CktIR generated SPICE netlist for gf180_comparator_7t

.subckt gf180_comparator_7t vdd vin vout vref vss
  M1 n1 n1 vdd vdd pfet_03v3 w=4u l=2u sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M2 vout n1 vdd vdd pfet_03v3 w=4u l=2u sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M3 n1 vin tail vss nfet_03v3 w=4u l=1u sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M4 vout vref tail vss nfet_03v3 w=4u l=1u sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M5 vbias vbias vss vss nfet_03v3 w=2u l=2u sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M6 tail vbias vss vss nfet_03v3 w=2u l=2u sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M7 vbias vss vdd vdd pfet_03v3 w=0.5u l=20u sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
.ends gf180_comparator_7t

* Standalone module .subckt (instantiate inside a testbench to simulate)
