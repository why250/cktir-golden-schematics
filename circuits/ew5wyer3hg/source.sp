
.subckt nor_cam_cell VDD VSS bl blb wl slb sl preb miss
CML ml VSS 20fF
XM1 q qb VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=0.84 nf=1 m=1
XM10 net0 sl VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM11 ml preb VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XM12 miss ml VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XM13 miss ml VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=0.5 nf=1 m=1
XM2 qb q VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=0.84 nf=1 m=1
XM3 q qb VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=0.42 nf=1 m=1
XM4 qb q VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=0.42 nf=1 m=1
XM5 q wl bl VSS sky130_fd_pr__nfet_01v8 l=0.15 w=0.55 nf=1 m=1
XM6 qb wl blb VSS sky130_fd_pr__nfet_01v8 l=0.15 w=0.55 nf=1 m=1
XM7 ml q net1 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM8 net1 slb VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM9 ml qb net0 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
.ends nor_cam_cell
