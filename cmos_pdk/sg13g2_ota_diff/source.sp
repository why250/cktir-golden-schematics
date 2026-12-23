* CktIR generated SPICE netlist for sg13g2_ota_diff

.subckt sg13g2_ota_diff d_ena ibias_20u vdd vinn vinp voutn voutp vss
  M10 #net2 gate_n__split_18 vss vss sg13_lv_nmos w=200u l=5u
  M1 vintn__split_20 vinp tail__split_16 vss sg13_lv_nmos w=10u l=0.5u
  M2 vintp__split_21 vinn tail__split_16 vss sg13_lv_nmos w=10u l=0.5u
  M3 vintn__split_20 gate_p__split_15 vdd vdd sg13_lv_pmos w=10u l=0.5u
  M9 ibias_20u gate_n__split_18 vss vss sg13_lv_nmos w=20u l=5u
  M16 gate_n__split_18 ena_n__split_17 vss vss sg13_lv_nmos w=5u l=0.13u
  M18 gate_p__split_15 ena__split_19 vdd vdd sg13_lv_pmos w=5u l=0.13u
  M14 ena__split_19 ena_n__split_17 vss vss sg13_lv_nmos w=5u l=0.13u
  M15 ena__split_19 ena_n__split_17 vdd vdd sg13_lv_pmos w=5u l=0.13u
  M17 ibias_20u ena__split_19 gate_n__split_18 vss sg13_lv_nmos w=5u l=0.13u
  M12 ena_n__split_17 d_ena vss vss sg13_lv_nmos w=5u l=0.13u
  M13 ena_n__split_17 d_ena vdd vdd sg13_lv_pmos w=5u l=0.13u
  M7 voutp #net1 vss vss sg13_lv_nmos w=20u l=5u
  M11_1 #net3 gate_n__split_18 N_SCH_1 vss sg13_lv_nmos w=5u l=5u
  M5 vintp__split_21 gate_p__split_15 vdd vdd sg13_lv_pmos w=10u l=0.5u
  M4 #net4 vintn__split_20 vdd vdd sg13_lv_pmos w=10u l=0.5u
  M6 #net5 vintp__split_21 vdd vdd sg13_lv_pmos w=10u l=0.5u
  M8 voutn #net1 vss vss sg13_lv_nmos w=20u l=5u
  Cstab1 gate_p__split_15 #net7 cap_cmomf w=80e-6 l=23.4e-6
  Cstab2 gate_p__split_15 #net6 cap_cmomf w=80e-6 l=23.4e-6
  M11 N_SCH_1 gate_n__split_18 vss vss sg13_lv_nmos w=5u l=5u
.ends sg13g2_ota_diff

* Standalone module .subckt (instantiate inside a testbench to simulate)
