
.subckt dut VDD VSS VREF
CINT VREF VSS 2p
XQ1 c1 VREF net7 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ2A c2 VREF net4 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ2B c2 VREF net4 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ2C c2 VREF net4 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ2D c2 VREF net4 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ2E c2 VREF net4 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ2F c2 VREF net4 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ2G c2 VREF net4 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
XQ2H c2 VREF net4 VSS sky130_fd_pr__npn_05v5_W1p00L1p00 m=1
R1 net7 net4 10.8k
R2 net7 VSS 42.6k
RBIAS VDD nbias 120k
RD1 VDD ntrip 540k
RD2 ntrip VSS 660k
RL1 VDD c1 94k
RL2 VDD c2 94k
XCINN cmpout ntrip net6 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=4 nf=2 m=1
XCINP net5 VREF net6 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=4 nf=2 m=1
XCLD net5 net5 VDD VDD sky130_fd_pr__pfet_01v8_lvt l=1 w=4 nf=2 m=1
XCLM cmpout net5 VDD VDD sky130_fd_pr__pfet_01v8_lvt l=1 w=4 nf=2 m=1
XCTAIL net6 nbias VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=8 nf=2 m=1
XINJ VREF cmpout VDD VDD sky130_fd_pr__pfet_01v8 l=0.5 w=2 nf=1 m=1
XINN VREF c2 net8 VSS sky130_fd_pr__nfet_01v8 l=1 w=16 nf=4 m=1
XINP net9 c1 net8 VSS sky130_fd_pr__nfet_01v8 l=1 w=16 nf=4 m=1
XLD net9 net9 VDD VDD sky130_fd_pr__pfet_01v8_lvt l=1 w=12 nf=2 m=1
XLM VREF net9 VDD VDD sky130_fd_pr__pfet_01v8_lvt l=1 w=12 nf=2 m=1
XNB nbias nbias VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=16 nf=4 m=1
XTAIL net8 nbias VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=32 nf=8 m=1
.ends dut
