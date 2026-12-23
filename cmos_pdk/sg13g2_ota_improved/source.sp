* CktIR generated SPICE netlist for sg13g2_ota_improved

.subckt sg13g2_ota_improved d_ena ibias_5u vdd vinn vinp vout vss
  M5 #net7 gate__split_15 vss vss sg13_lv_nmos w=6u l=5u
  M4 #net2 gate_p__split_17 vdd vdd sg13_lv_pmos w=3u l=0.5u
  M1 #net5 vinp tail__split_21 vss sg13_lv_nmos w=1u l=0.5u
  M2 #net6 vinn tail__split_21 vss sg13_lv_nmos w=1u l=0.5u
  M3 #net3 gate_p__split_17 vdd vdd sg13_lv_pmos w=3u l=0.5u
  M6 #net1 gate__split_15 vss vss sg13_lv_nmos w=2u l=5u
  Mpd5 gate__split_15 ena_n__split_14 vss vss sg13_lv_nmos w=1u l=0.13u
  Mpd3 ena__split_19 ena_n__split_14 vss vss sg13_lv_nmos w=1u l=0.13u
  Mpd4 ena__split_19 ena_n__split_14 vdd vdd sg13_lv_pmos w=1u l=0.13u
  Mpd6 #net1 ena__split_19 gate__split_15 vss sg13_lv_nmos w=1u l=0.13u
  M2c vout dp_casc__split_23 #net6 vss sg13_lv_nmos w=1u l=0.5u
  M1c gate_p__split_17 dp_casc__split_23 #net5 vss sg13_lv_nmos w=1u l=0.5u
  M4c vout gate_pc__split_18 #net2 vdd sg13_lv_pmos w=3u l=0.5u
  M3c gate_p__split_17 gate_pc__split_18 #net3 vdd sg13_lv_pmos w=3u l=0.5u
  M7 #net4 gate__split_15 vss vss sg13_lv_nmos w=2u l=5u
  Mpd8 gate_p__split_17 ena__split_19 vdd vdd sg13_lv_pmos w=1u l=0.13u
  M8_1 N_SCH_1 gate_pc__split_18 vdd vdd sg13_lv_pmos w=3u l=0.5u
  M9_1 N_SCH_2 gate_pc__split_18 vdd vdd sg13_lv_pmos w=3u l=0.5u
  Mpd7 gate_pc__split_18 ena__split_19 vdd vdd sg13_lv_pmos w=1u l=0.13u
  M10_3 N_SCH_3 dp_casc__split_23 N_SCH_4 vss sg13_lv_nmos w=1u l=0.5u
  Mpd1 ena_n__split_14 d_ena vss vss sg13_lv_nmos w=1u l=0.13u
  Mpd2 ena_n__split_14 d_ena vdd vdd sg13_lv_pmos w=1u l=0.13u
  Mpd11 vout ena_n__split_24 vss vss sg13_lv_nmos w=0.5u l=0.13u
  M10_4 N_SCH_4 dp_casc__split_23 tail__split_21 vss sg13_lv_nmos w=1u l=0.5u
  Mdecoup1 vss gate__split_15 vss vss sg13_lv_nmos w=8u l=1u
  Mdecoup3 vdd gate_pc__split_18 vdd vdd sg13_lv_pmos w=12u l=0.5u
  M10_2 N_SCH_5 dp_casc__split_23 N_SCH_3 vss sg13_lv_nmos w=1u l=0.5u
  M10_1 dp_casc__split_23 dp_casc__split_23 N_SCH_5 vss sg13_lv_nmos w=1u l=0.5u
  M8_2 N_SCH_6 gate_pc__split_18 N_SCH_1 vdd sg13_lv_pmos w=3u l=0.5u
  M8_3 N_SCH_7 gate_pc__split_18 N_SCH_6 vdd sg13_lv_pmos w=3u l=0.5u
  M9_2 N_SCH_8 gate_pc__split_18 N_SCH_2 vdd sg13_lv_pmos w=3u l=0.5u
  M9_3 N_SCH_9 gate_pc__split_18 N_SCH_8 vdd sg13_lv_pmos w=3u l=0.5u
  M8_4 gate_pc__split_18 gate_pc__split_18 N_SCH_7 vdd sg13_lv_pmos w=3u l=0.5u
  M9_4 dp_casc__split_23 gate_pc__split_18 N_SCH_9 vdd sg13_lv_pmos w=3u l=0.5u
.ends sg13g2_ota_improved

* Standalone module .subckt (instantiate inside a testbench to simulate)
