* CktIR generated SPICE netlist for sky130_ldo_regulator

.subckt sky130_ldo_regulator GND VDD VReg VSS Vreference bias
  Vin VDD GND DC 1.8
  V2 VSS GND DC -1.5
  Vref Vreference GND DC 0.675
  I0 VDD bias DC 50u
  C1 #net1 #net2 30p
  R1 #net2 VReg 20
  R2 VReg #net3 500k
  R3 #net3 GND 500k
  C2 VReg GND 100p
  Mpass VReg #net1 VDD VDD sky130_fd_pr__pfet_01v8 w=21.818 l=0.15 m=1000 sd=0 ad='int((nf+1)/2) * W/nf * 0.29' nrs='0.29 / W' pd='2*int((nf+1)/2) * (W/nf + 0.29)' sb=0 nrd='0.29 / W' as='int((nf+2)/2) * W/nf * 0.29' ps='2*int((nf+2)/2) * (W/nf + 0.29)' sa=0
  IL VReg GND DC 40m
.ends sky130_ldo_regulator

* Standalone module .subckt (instantiate inside a testbench to simulate)
