* CktIR generated SPICE netlist for sg13g2_charge_pump

.subckt sg13g2_charge_pump DN GND SUB! UP VBGR VCP VDD
  M2 Vbn__split_11 Vbn__split_11 #net5 SUB! sg13_lv_nmos w=40.7u l=2u nrs=expr('0.29 / @W ') nrd=expr('0.29 / @W ')
  M8 #net2 GND VDD NW sg13_lv_pmos w=29.6u l=2u
  M11 Vbp Vbp #net2 NW sg13_lv_pmos w=163.6u l=2u
  M3 Vbn__split_11 Vbp__split_13 #net1 NW sg13_lv_pmos w=163.6u l=2u
  M4 #net1 GND VDD NW sg13_lv_pmos w=29.6u l=2u
  M7 #net3 UP VDD NW sg13_lv_pmos w=29.6u l=2u
  M9 VCP Vbp__split_13 #net3 NW sg13_lv_pmos w=179.96u l=2u
  M10 #net5 VDD GND SUB! sg13_lv_nmos w=6u l=2u nrs=expr('0.29 / @W ') nrd=expr('0.29 / @W ')
  M1 #net4 DN GND SUB! sg13_lv_nmos w=6u l=2u nrs=expr('0.29 / @W ') nrd=expr('0.29 / @W ')
  M5 VCP Vbn__split_11 #net4 SUB! sg13_lv_nmos w=35.50u l=2u nrs=expr('0.29 / @W ') nrd=expr('0.29 / @W ')
  M6 Vbp VBGR GND SUB! sg13_lv_nmos w=3.9u l=2u nrs=expr('0.29 / @W ') nrd=expr('0.29 / @W ')
.ends sg13g2_charge_pump

* Standalone module .subckt (instantiate inside a testbench to simulate)
