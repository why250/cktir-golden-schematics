* CktIR generated SPICE netlist for sg13g2_bandgap_simple

.subckt sg13g2_bandgap_simple GND v1 v2 v3 v_dd vg1 vg2 vg3 vg4 vref
  Vdd v_dd GND DC 1.5
  Q1 GND GND #net2 pnpMPA m=2
  Q2 GND GND v3__split_10 pnpMPA m=32
  M1A #net4 vg1__split_12 v1__split_21 GND sg13_lv_nmos w=15u l=1u
  Q3 GND GND #net1 pnpMPA m=32
  M4B vg2__split_17 vg3__split_19 #net5 v_dd sg13_lv_pmos w=50u l=1u
  M1B vg1__split_12 vg2__split_17 #net4 GND sg13_lv_nmos w=15u l=1u
  M2A #net3 vg1__split_12 v2__split_22 GND sg13_lv_nmos w=15u l=1u
  M2B vg3__split_19 vg2__split_17 #net3 GND sg13_lv_nmos w=15u l=1u
  M4A #net5 vg4__split_11 v_dd v_dd sg13_lv_pmos w=50u l=1u
  M3B vg4__split_11 vg3__split_19 #net6 v_dd sg13_lv_pmos w=50u l=1u
  M3A #net6 vg4__split_11 v_dd v_dd sg13_lv_pmos w=50u l=1u
  M5A #net7 vg4__split_11 v_dd v_dd sg13_lv_pmos w=50u l=1u
  M5B #net8 vg3__split_19 #net7 v_dd sg13_lv_pmos w=50u l=1u
  Mstartup #net9 #net9 vg3__split_19 v_dd sg13_lv_pmos w=0.5u l=10u
.ends sg13g2_bandgap_simple

* Standalone module .subckt (instantiate inside a testbench to simulate)
