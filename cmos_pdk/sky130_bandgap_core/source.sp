* CktIR generated SPICE netlist for sky130_bandgap_core

.subckt sky130_bandgap_core Va Vb Vbg
  R3 Vb Vbneg__split_5 sky130_fd_pr__res_xhigh_po_2p85 w=2.85 l=31.52
  R4 GND__split_6 GND__split_6 sky130_fd_pr__res_xhigh_po_2p85 w=2.85 l=31.52
  R2 GND__split_6 GND__split_6 sky130_fd_pr__res_xhigh_po_2p85 w=2.85 l=31.52
  R6 Va N_SCH_1 sky130_fd_pr__res_xhigh_po_2p85 w=2.85 l=31.52
  R7 N_SCH_1 N_SCH_2 sky130_fd_pr__res_xhigh_po_2p85 w=2.85 l=31.52
  R8 N_SCH_2 N_SCH_3 sky130_fd_pr__res_xhigh_po_2p85 w=2.85 l=31.52
  R10 N_SCH_3 N_SCH_4 sky130_fd_pr__res_xhigh_po_2p85 w=2.85 l=31.52
  R11 N_SCH_4 N_SCH_5 sky130_fd_pr__res_xhigh_po_2p85 w=2.85 l=31.52
  R9 N_SCH_5 GND__split_6 sky130_fd_pr__res_xhigh_po_2p85 w=2.85 l=21.5
  R12 Vb N_SCH_6 sky130_fd_pr__res_xhigh_po_2p85 w=2.85 l=31.52
  R13 N_SCH_6 N_SCH_7 sky130_fd_pr__res_xhigh_po_2p85 w=2.85 l=31.52
  R14 N_SCH_7 N_SCH_8 sky130_fd_pr__res_xhigh_po_2p85 w=2.85 l=31.52
  R15 N_SCH_8 N_SCH_9 sky130_fd_pr__res_xhigh_po_2p85 w=2.85 l=31.52
  R25 N_SCH_9 N_SCH_10 sky130_fd_pr__res_xhigh_po_2p85 w=2.85 l=31.52
  R1 N_SCH_10 GND__split_6 sky130_fd_pr__res_xhigh_po_2p85 w=2.85 l=21.5
  R5 GND__split_6 GND__split_6 sky130_fd_pr__res_xhigh_po_2p85 w=2.85 l=21.5
  R16 GND__split_6 GND__split_6 sky130_fd_pr__res_xhigh_po_2p85 w=2.85 l=21.5
  R17 Vbg N_SCH_11 sky130_fd_pr__res_xhigh_po_2p85 w=2.85 l=31.52
  R18 N_SCH_11 N_SCH_12 sky130_fd_pr__res_xhigh_po_2p85 w=2.85 l=31.52
  R19 N_SCH_12 N_SCH_13 sky130_fd_pr__res_xhigh_po_2p85 w=2.85 l=31.52
  R20 N_SCH_13 N_SCH_14 sky130_fd_pr__res_xhigh_po_2p85 w=2.85 l=31.52
  R21 N_SCH_14 GND__split_6 sky130_fd_pr__res_xhigh_po_2p85 w=2.85 l=16.62
  R22 GND__split_6 GND__split_6 sky130_fd_pr__res_xhigh_po_2p85 w=2.85 l=16.62 m=2
.ends sky130_bandgap_core

* Standalone module .subckt (instantiate inside a testbench to simulate)
