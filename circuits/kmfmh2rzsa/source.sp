
.subckt nor_rom_4x4 VDD VSS preb wl0 wl1 wl2 wl3 bl0 bl1 bl2 bl3
XM01 VSS wl0 bl1 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM03 VSS wl0 bl3 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM11 VSS wl1 bl1 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM12 VSS wl1 bl2 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM20 VSS wl2 bl0 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM22 VSS wl2 bl2 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM23 VSS wl2 bl3 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM30 VSS wl3 bl0 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XM31 VSS wl3 bl1 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=1 nf=1 m=1
XMP0 bl0 preb VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XMP1 bl1 preb VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XMP2 bl2 preb VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XMP3 bl3 preb VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
.ends nor_rom_4x4
