* CktIR generated SPICE netlist for sg13g2_bandgap_banba

.subckt sg13g2_bandgap_banba d_ena vdd vref_0v6 vss
  Q1 vss vss #net1 pnpMPA m=2
  Q2 vss vss v3__split_9 pnpMPA m=32
  M4 #net3 vg__split_11 #net11 vdd sg13_lv_pmos w=5u l=1u
  M1 #net4 vg__split_11 #net10 vdd sg13_lv_pmos w=5u l=1u
  M2 #net5 vg__split_11 #net9 vdd sg13_lv_pmos w=5u l=1u
  M3 #net2 vg__split_11 #net8 vdd sg13_lv_pmos w=5u l=1u
  M5 vg__split_11 ena_n__split_17 vss vss sg13_lv_nmos w=1u l=0.13u
  M10 ena_n__split_17 d_ena vss vss sg13_lv_nmos w=1.0u l=0.13u
  M11 ena_n__split_17 d_ena vdd vdd sg13_lv_pmos w=5u l=0.13u
  Mstab2 vdd vg__split_11 vdd vdd sg13_lv_pmos w=300u l=1u
  Mstab1 vss v1 vss vss sg13_lv_nmos w=300u l=1u
  M3sw #net8 ena_n__split_17 vdd vdd sg13_lv_pmos w=5u l=0.13u
  M2sw #net9 ena_n__split_17 vdd vdd sg13_lv_pmos w=5u l=0.13u
  M1sw #net10 ena_n__split_17 vdd vdd sg13_lv_pmos w=5u l=0.13u
  M4sw #net11 ena_n__split_17 vdd vdd sg13_lv_pmos w=5u l=0.13u
.ends sg13g2_bandgap_banba

* Standalone module .subckt (instantiate inside a testbench to simulate)
