* CktIR generated SPICE netlist for sg13g2_ota_5t

.subckt sg13g2_ota_5t d_ena ibias_20u vdd vinn vinp vout vss
  M5 tail__split_14 gate_n__split_13 vss vss sg13_lv_nmos w=0.5u l=5u
  M4 vout gate_p__split_12 vdd vdd sg13_lv_pmos w=1.5u l=5u
  M1 gate_p__split_12 vinp tail__split_14 vss sg13_lv_nmos w=2u l=5u
  M2 vout vinn tail__split_14 vss sg13_lv_nmos w=2u l=5u
  M3 gate_p__split_12 gate_p__split_12 vdd vdd sg13_lv_pmos w=1.5u l=5u
  M6 ibias_20u gate_n__split_13 vss vss sg13_lv_nmos w=2.5u l=5u
  M9 gate_n__split_13 ena_n__split_15 vss vss sg13_lv_nmos w=0.5u l=0.13u
  M11 gate_p__split_12 ena__split_16 vdd vdd sg13_lv_pmos w=1.5u l=0.13u
  M7 ena__split_16 ena_n__split_15 vss vss sg13_lv_nmos w=0.5u l=0.13u
  M8 ena__split_16 ena_n__split_15 vdd vdd sg13_lv_pmos w=1.5u l=0.13u
  M10 ibias_20u ena__split_16 gate_n__split_13 vss sg13_lv_nmos w=0.5u l=0.13u
  M12 ena_n__split_15 d_ena vss vss sg13_lv_nmos w=0.5u l=0.13u
  M13 ena_n__split_15 d_ena vdd vdd sg13_lv_pmos w=1.5u l=0.13u
.ends sg13g2_ota_5t

* Standalone module .subckt (instantiate inside a testbench to simulate)
