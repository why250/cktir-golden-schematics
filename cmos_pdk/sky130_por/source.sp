* CktIR generated SPICE netlist for sky130_por

.subckt sky130_por bandgap_ena bandgap_sel bandgap_trim[15:0] gpio1_1 ldo_ena ldo_ref_sel por porb porb_h[0] porb_h[1] vbg vbg_test_to_gpio1_1[1:0] vbgsc vbgtc vccd0 vdda0 vddio vssa0 vssd0 vssio
  C1 vbgpwr vssio sky130_fd_pr__cap_mim_m3_1 w=10 l=10 mf=18
  C2 vcmosref vssio sky130_fd_pr__cap_mim_m3_1 w=10 l=10 mf=10
.ends sky130_por

* Standalone module .subckt (instantiate inside a testbench to simulate)
