
.subckt astra_027_cmos_dual_rail_level_shifter vddl vdd VSS vin out outb
CB outb VSS 500f
CL out VSS 500f
XM1 nl nr vdd vdd sky130_fd_pr__pfet_g5v0d10v5 l=1 w=1 nf=1 m=1
XM10 outb nr VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=0.5 w=8 nf=2 m=1
XM2 nr nl vdd vdd sky130_fd_pr__pfet_g5v0d10v5 l=1 w=1 nf=1 m=1
XM3 nl vin VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=0.5 w=24 nf=4 m=1
XM4 nr vinb VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=0.5 w=24 nf=4 m=1
XM5 vinb vin vddl vddl sky130_fd_pr__pfet_g5v0d10v5 l=0.5 w=4 nf=1 m=1
XM6 vinb vin VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=0.5 w=2 nf=1 m=1
XM7 out nl vdd vdd sky130_fd_pr__pfet_g5v0d10v5 l=0.5 w=16 nf=4 m=1
XM8 out nl VSS VSS sky130_fd_pr__nfet_g5v0d10v5 l=0.5 w=8 nf=2 m=1
XM9 outb nr vdd vdd sky130_fd_pr__pfet_g5v0d10v5 l=0.5 w=16 nf=4 m=1
.ends astra_027_cmos_dual_rail_level_shifter
