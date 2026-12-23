* CktIR generated SPICE netlist for gf180_por_top

.subckt gf180_por_top ena por por_unbuf porb vdd3v3 vss
  M1 nb1__split_19 nb1__split_19 #net2 vss nfet_03v3 w=6u l=0.28u nf=12 sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M2 #net1 vpb__split_17 #net7 vdd3v3 pfet_03v3 w=6.0u l=0.28u nf=12 sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M3 vfb__split_16 vfb__split_16 #net1 vdd3v3 pfet_03v3 w=6u l=0.28u nf=12 sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M4 p1__split_18 vpb__split_17 #net6 vdd3v3 pfet_03v3 w=0.5u l=0.28u sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M5 nb1__split_19 vfb__split_16 p1__split_18 vdd3v3 pfet_03v3 w=0.5u l=0.28u sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M6 #net2 #net2 vss vss nfet_03v3 w=6u l=0.28u nf=12 sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M7 pb1__split_23 nb1__split_19 n1__split_21 vss nfet_03v3 w=0.5u l=0.28u sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M8 n1__split_21 #net2 vss vss nfet_03v3 w=0.5u l=0.28u sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M9 pb1__split_23 pb1__split_23 #net3 vdd3v3 pfet_03v3 w=4u l=0.28u nf=8 sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M10 #net3 #net3 #net5 vdd3v3 pfet_03v3 w=4u l=0.28u nf=8 sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M11 p2__split_24 #net3 #net4 vdd3v3 pfet_03v3 w=0.5u l=0.28u sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M12 vcap__split_25 pb1__split_23 p2__split_24 vdd3v3 pfet_03v3 w=0.5u l=0.28u sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  C1 vcap__split_25 vss cap_mim_2f0_m4m5_noshield w=10e-6 l=10e-6 m=36
  D1 vss ena diode_nd2ps_03v3
  M13 #net9 #net9 vss vss nfet_03v3 w=8.0u l=0.28u nf=8 sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M14 #net10 #net10 #net9 vss nfet_03v3 w=8.0u l=0.28u nf=8 sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M15 vdd3v3 vdd3v3 vdd3v3 vdd3v3 pfet_03v3 w=0.5u l=0.28u m=2 sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M16 vdd3v3 vdd3v3 p1 vdd3v3 pfet_03v3 w=0.5u l=0.28u sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M17 vfb vdd3v3 p1 vdd3v3 pfet_03v3 w=0.5u l=0.28u sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M18 vdd3v3 vdd3v3 vfb vdd3v3 pfet_03v3 w=0.5u l=0.28u sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M19 vss vss vss vss nfet_03v3 w=0.5u l=0.28u sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M20 n1 vss vss vss nfet_03v3 w=0.5u l=0.28u sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M21 n1 vss nb1 vss nfet_03v3 w=0.5u l=0.28u sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M22 nb1 vss vss vss nfet_03v3 w=0.5u l=0.28u sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M23 vdd3v3 vdd3v3 p2 vdd3v3 pfet_03v3 w=0.5u l=0.28u sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M24 pb1 vdd3v3 p2 vdd3v3 pfet_03v3 w=0.5u l=0.28u sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  M25 vdd3v3 vdd3v3 pb1 vdd3v3 pfet_03v3 w=0.5u l=0.28u sd=0 ad='int((nf+1)/2) * W/nf * 0.18u' nrs='0.18u / W' pd='2*int((nf+1)/2) * (W/nf + 0.18u)' sb=0 nrd='0.18u / W' as='int((nf+2)/2) * W/nf * 0.18u' ps='2*int((nf+2)/2) * (W/nf + 0.18u)' sa=0
  C3 vref vpb__split_17 cap_mim_2f0_m4m5_noshield w=10e-6 l=10e-6 m=4
.ends gf180_por_top

* Standalone module .subckt (instantiate inside a testbench to simulate)
