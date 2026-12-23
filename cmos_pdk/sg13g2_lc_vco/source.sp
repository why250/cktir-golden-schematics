* CktIR generated SPICE netlist for sg13g2_lc_vco

.subckt sg13g2_lc_vco FOUT GND SUB! VBGR VCTRL VDD
  L_x1 N_SCH_1 N_SCH_2 1n
  M5 Vx Vgs GND SUB! sg13_lv_nmos w=384u l=1u
  M4 OUTp__split_12 OUTn__split_13 VDD__split_14 NW sg13_lv_pmos w=36u l=0.13u
  M3 OUTn__split_13 OUTp__split_12 VDD__split_14 NW sg13_lv_pmos w=36u l=0.13u
  M2 OUTp__split_12 OUTn__split_13 Vx SUB! sg13_lv_nmos w=21.99u l=0.13u
  M1 OUTn__split_13 OUTp__split_12 Vx SUB! sg13_lv_nmos w=21.99u l=0.13u
  M6 Vgs Vgs GND SUB! sg13_lv_nmos w=64u l=1u
  C1 OUTn__split_13 OUTp__split_12 SUB! cap_rfcmim w=21.9e-6 l=21.9e-6
  C3 OUTp VCTRL OUTn N_SCH_3 sg13_hv_svaricap w=9.74u l=0.8u
  C2 OUTp VCTRL OUTn N_SCH_4 sg13_hv_svaricap w=9.74u l=0.8u
  M7 Vgs VBGR VDD__split_15 NWa sg13_lv_pmos w=38u l=1u
  M8 FOUT OUTp__split_12 VDD NW sg13_lv_pmos w=15u l=0.13u
  M9 FOUT OUTp__split_12 GND SUB! sg13_lv_nmos w=1.5u l=0.13u
  M10 #net1 OUTn__split_13 VDD NW sg13_lv_pmos w=15u l=0.13u
  M11 #net1 OUTn__split_13 GND SUB! sg13_lv_nmos w=1.5u l=0.13u
.ends sg13g2_lc_vco

* Standalone module .subckt (instantiate inside a testbench to simulate)
