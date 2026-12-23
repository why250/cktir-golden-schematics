* CktIR generated SPICE netlist for gf180_por_schmitt

.subckt gf180_por_schmitt in out vdd3v3 vss
  M1 out in #net1 vss nfet_03v3 w=1.5u l=0.28u nf=2 sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M2 out in xxx vdd3v3 pfet_03v3 w=0.75u l=0.28u sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M3 xxx in vdd3v3 vdd3v3 pfet_03v3 w=3u l=0.28u nf=4 sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M4 #net1 in vss vss nfet_03v3 w=1.5u l=0.28u nf=2 sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M5 #net1 out vdd3v3 vss nfet_03v3 w=6u l=0.56u sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M6 xxx out vss vdd3v3 pfet_03v3 w=3u l=0.56u sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
.ends gf180_por_schmitt

* Standalone module .subckt (instantiate inside a testbench to simulate)
