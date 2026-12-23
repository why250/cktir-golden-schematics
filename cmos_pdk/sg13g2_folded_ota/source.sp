* CktIR generated SPICE netlist for sg13g2_folded_ota

.subckt sg13g2_folded_ota VDD VOUT VSS Vbn Vbp VinN VinP
  M1 #net2 VinP #net1 VSS sg13_hv_nmos w=28u l=1u
  M2 #net3 VinN #net1 VSS sg13_hv_nmos w=28u l=1u
  M3 #net1 #net8 VSS VSS sg13_hv_nmos w=15u l=1u
  M4 #net2 #net7 VDD VDD sg13_hv_pmos w=14u l=1u
  M5 #net3 #net7 VDD VDD sg13_hv_pmos w=14u l=1u
  M6 #net4 Vbp #net2 VDD sg13_hv_pmos w=2u l=1u
  M7 VOUT Vbp #net3 VDD sg13_hv_pmos w=2u l=1u
  M8 #net4 Vbn #net5 VSS sg13_hv_nmos w=7u l=1u
  M9 VOUT Vbn #net6 VSS sg13_hv_nmos w=7u l=1u
  M10 #net5 #net4 VSS VSS sg13_hv_nmos w=7u l=1u
  M11 #net6 #net4 VSS VSS sg13_hv_nmos w=7u l=1u
  M12 #net8 #net8 VSS VSS sg13_hv_nmos w=15u l=1u
  I0 VDD #net8 DC 50u
  M13 #net7 #net7 VDD VDD sg13_hv_pmos w=14u l=1u
  I1 #net7 VSS DC 50u
.ends sg13g2_folded_ota

* Standalone module .subckt (instantiate inside a testbench to simulate)
