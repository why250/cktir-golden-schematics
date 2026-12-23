* CktIR generated SPICE netlist for sky130_opamp_ef

.subckt sky130_opamp_ef ena inm inp out vdd vss
  M4 pdrv1 #net1 vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=2 l=0.5 nf=2 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M5 vdd #net1 #net1 vdd sky130_fd_pr__pfet_g5v0d10v5 w=2 l=0.5 nf=2 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M9 vcomn1 nbias vss vss sky130_fd_pr__nfet_g5v0d10v5 w=1 l=0.5 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M10 vss nbias nbias vss sky130_fd_pr__nfet_g5v0d10v5 w=4 l=0.5 nf=4 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  R1 vdd #net4 sky130_fd_pr__res_xhigh_po_0p35 l=100
  M20 out pdrv1 vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=200 l=0.5 nf=200 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M22 out ndrv vss vss sky130_fd_pr__nfet_g5v0d10v5 w=120 l=0.5 nf=120 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M24 pbias nbias vss vss sky130_fd_pr__nfet_g5v0d10v5 w=1 l=0.5 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M25 vdd pbias pbias vdd sky130_fd_pr__pfet_g5v0d10v5 w=1 l=0.5 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M26 vcomp pbias vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=2 l=0.5 nf=2 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M27 #net2 inm vcomp vdd sky130_fd_pr__pfet_g5v0d10v5 w=2 l=0.5 nf=2 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M28 vcomp inp ndrv vdd sky130_fd_pr__pfet_g5v0d10v5 w=2 l=0.5 nf=2 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M29 ndrv #net2 vss vss sky130_fd_pr__nfet_g5v0d10v5 w=1 l=0.5 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M30 vss #net2 #net2 vss sky130_fd_pr__nfet_g5v0d10v5 w=1 l=0.5 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M1 #net1 inm vcomn1 vss sky130_fd_pr__nfet_g5v0d10v5 w=1 l=0.5 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M2 vcomn1 inp pdrv1 vss sky130_fd_pr__nfet_g5v0d10v5 w=1 l=0.5 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M3 pdrv2 #net3 vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=2 l=0.5 nf=2 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M6 vdd #net3 #net3 vdd sky130_fd_pr__pfet_g5v0d10v5 w=2 l=0.5 nf=2 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M7 vcomn2 nbias vss vss sky130_fd_pr__nfet_g5v0d10v5 w=1 l=0.5 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M8 #net3 inm vcomn2 vss sky130_fd_pr__nfet_03v3_nvt w=1 l=0.5 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M11 vcomn2 inp pdrv2 vss sky130_fd_pr__nfet_03v3_nvt w=1 l=0.5 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  M12 vdd pdrv2 out vdd sky130_fd_pr__pfet_g5v0d10v5 w=200 l=0.5 nf=200 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  XD1 inp vss sky130_fd_pr__diode_pw2nd_05v5
  M13 #net4 ena nbias vss sky130_fd_pr__nfet_g5v0d10v5 w=1 l=0.5 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  XD2 ena vss sky130_fd_pr__diode_pw2nd_05v5
  XD3 inm vss sky130_fd_pr__diode_pw2nd_05v5
.ends sky130_opamp_ef

* Standalone module .subckt (instantiate inside a testbench to simulate)
