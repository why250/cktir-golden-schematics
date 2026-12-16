
.subckt lewis_gray_comparator VDD VSS clk vinp vinn vrefn vrefp outp outn
XM1 net1 vinp VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=2 nf=1 m=1
XM2 net1 vrefn VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=2 nf=1 m=1
XM3 net0 vinn VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=2 nf=1 m=1
XM4 net0 vrefp VSS VSS sky130_fd_pr__nfet_01v8 l=0.5 w=2 nf=1 m=1
XMB1 outp xl VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XMB2 outp xl VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=0.5 nf=1 m=1
XMB3 outn xr VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XMB4 outn xr VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=0.5 nf=1 m=1
XMN5 xl xr net2 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=1 m=1
XMN6 xr xl net3 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=1 m=1
XMP5 xl xr VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=2 nf=1 m=1
XMP6 xr xl VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=2 nf=1 m=1
XMR1 xl clk VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XMR2 xr clk VDD VDD sky130_fd_pr__pfet_01v8 l=0.15 w=1 nf=1 m=1
XMS0 net2 clk net1 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=1 m=1
XMS1 net3 clk net0 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=1 m=1
.ends lewis_gray_comparator
