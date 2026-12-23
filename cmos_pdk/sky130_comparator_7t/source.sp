* CktIR generated SPICE netlist for sky130_comparator_7t

.subckt sky130_comparator_7t vdd vin vout vref vss
  M1 #net1 #net1 vdd vdd sky130_fd_pr__pfet_01v8 w=2.0 l=0.5 sd=0 ad=expr('int((@nf + 1)/2) * @W / @nf * 0.29') nrs=expr('0.29 / @W ') pd=expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)') sb=0 nrd=expr('0.29 / @W ') as=expr('int((@nf + 2)/2) * @W / @nf * 0.29') ps=expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)') sa=0
  M2 vout #net1 vdd vdd sky130_fd_pr__pfet_01v8 w=2.0 l=0.5 sd=0 ad=expr('int((@nf + 1)/2) * @W / @nf * 0.29') nrs=expr('0.29 / @W ') pd=expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)') sb=0 nrd=expr('0.29 / @W ') as=expr('int((@nf + 2)/2) * @W / @nf * 0.29') ps=expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)') sa=0
  M3 #net1 vin #net2 vss sky130_fd_pr__nfet_01v8 w=1.0 l=0.5 sd=0 ad=expr('int((@nf + 1)/2) * @W / @nf * 0.29') nrs=expr('0.29 / @W ') pd=expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)') sb=0 nrd=expr('0.29 / @W ') as=expr('int((@nf + 2)/2) * @W / @nf * 0.29') ps=expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)') sa=0
  M4 vout vref #net2 vss sky130_fd_pr__nfet_01v8 w=1.0 l=0.5 sd=0 ad=expr('int((@nf + 1)/2) * @W / @nf * 0.29') nrs=expr('0.29 / @W ') pd=expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)') sb=0 nrd=expr('0.29 / @W ') as=expr('int((@nf + 2)/2) * @W / @nf * 0.29') ps=expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)') sa=0
  M5 #net2 vbias vss vss sky130_fd_pr__nfet_01v8 w=2.0 l=1.0 sd=0 ad=expr('int((@nf + 1)/2) * @W / @nf * 0.29') nrs=expr('0.29 / @W ') pd=expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)') sb=0 nrd=expr('0.29 / @W ') as=expr('int((@nf + 2)/2) * @W / @nf * 0.29') ps=expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)') sa=0
  M6 vbias vbias vss vss sky130_fd_pr__nfet_01v8 w=2.0 l=1.0 sd=0 ad=expr('int((@nf + 1)/2) * @W / @nf * 0.29') nrs=expr('0.29 / @W ') pd=expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)') sb=0 nrd=expr('0.29 / @W ') as=expr('int((@nf + 2)/2) * @W / @nf * 0.29') ps=expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)') sa=0
  M7 vbias vss vdd vdd sky130_fd_pr__pfet_01v8 w=0.5 l=7.2 sd=0 ad=expr('int((@nf + 1)/2) * @W / @nf * 0.29') nrs=expr('0.29 / @W ') pd=expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)') sb=0 nrd=expr('0.29 / @W ') as=expr('int((@nf + 2)/2) * @W / @nf * 0.29') ps=expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)') sa=0
.ends sky130_comparator_7t

* Standalone module .subckt (instantiate inside a testbench to simulate)
