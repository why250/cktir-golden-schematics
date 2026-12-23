* CktIR generated SPICE netlist for sg13g2_current_mirror_improved

.subckt sg13g2_current_mirror_improved GND out1 out2 out3 v_dd v_gs
  Vdd v_dd GND DC 1.5
  M1 v_gs v_gs GND GND sg13_lv_nmos w=4u l=5u
  Ibias v_dd v_gs DC 20u
  M2 #net1 v_gs GND GND sg13_lv_nmos w=2u l=5u
  M3 #net2 v_gs GND GND sg13_lv_nmos w=4u l=5u
  M4 #net3 v_gs GND GND sg13_lv_nmos w=8u l=5u
  Vout1 out1 GND DC 0.6
  Vout2 out2 GND DC 0.6
  Vout3 out3 GND DC 0.6
.ends sg13g2_current_mirror_improved

* Standalone module .subckt (instantiate inside a testbench to simulate)
