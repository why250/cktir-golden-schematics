
.subckt ldo_ota5 vin VSS fb vref ibias vout
XMBIAS ibias ibias VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=64 nf=8 m=1
XMINN vgate vref vtail VSS sky130_fd_pr__nfet_01v8 l=1 w=64 nf=8 m=1
XMINP vmirror fb vtail VSS sky130_fd_pr__nfet_01v8 l=1 w=64 nf=8 m=1
XMLOAD vmirror vmirror vin vin sky130_fd_pr__pfet_01v8 l=0.4 w=64 nf=8 m=1
XMLOUT vgate vmirror vin vin sky130_fd_pr__pfet_01v8 l=0.4 w=64 nf=8 m=1
XMPASS vout vgate vin vin sky130_fd_pr__pfet_01v8 l=0.15 w=256 nf=32 m=10
XMTAIL vtail ibias VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=128 nf=16 m=1
.ends ldo_ota5
