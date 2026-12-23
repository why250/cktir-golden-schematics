* CktIR generated SPICE netlist for sg13g2_bmr_bias

.subckt sg13g2_bmr_bias 0 GND VDD
  VDD VDD GND DC 3.3
  R1 #net4 0 8.64k
  M1 #net5 #net3 #net4 0 sg13_hv_nmos w=15u l=1u
  M2 #net3 #net3 0 0 sg13_hv_nmos w=3.75u l=1u
  M3 #net3 #net2 VDD VDD sg13_hv_pmos w=3.5u l=1u
  M4 #net5 #net2 VDD VDD sg13_hv_pmos w=3.5u l=1u
  M5 #net1 #net5 0 0 sg13_hv_nmos w=3.75u l=1u
  M6 #net2 #net3 0 0 sg13_hv_nmos w=3.75u l=1u
  M7 #net1 #net1 VDD VDD sg13_hv_pmos w=3.5u l=1u
  M8 #net2 #net1 VDD VDD sg13_hv_pmos w=3.5u l=1u
.ends sg13g2_bmr_bias

* Standalone module .subckt (instantiate inside a testbench to simulate)
