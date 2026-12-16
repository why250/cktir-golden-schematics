
.subckt folded_cascode_ota VDD VSS iref vinn vinp vout
CCOMP vout net11 1.37pF
CGNC gnc VSS 9pF
CGPC gpc VDD 3pF
XMBAUX pda iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=8 nf=2 m=1
XMBCUR net13 iref VSS VSS sky130_fd_pr__nfet_01v8 l=1.4 w=30 nf=2 m=1
XMCD net3 net0 VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=24 nf=4 m=1
XMCO n2 net0 VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=24 nf=4 m=1
XMD net0 ncb net3 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=18 nf=3 m=1
XMFCN net1 gpc p2 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=144 nf=18 m=1
XMFCP net0 vpc net17 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=144 nf=18 m=1
XMFN p2 vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=390 nf=48 m=1
XMFP net17 vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=384 nf=48 m=1
XMHR1F VDD net9 net14 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=0.5 nf=1 m=1
XMHR1I net14 iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=3.2 nf=1 m=1
XMHS1F VDD p2 net6 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=0.5 nf=1 m=1
XMHS1I net6 iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=3.2 nf=1 m=1
XMINN p2 vinp net21 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=200 nf=20 m=1
XMINP net17 vinn net7 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=200 nf=20 m=1
XMLOAD vout obias VDD VDD sky130_fd_pr__pfet_01v8 l=0.6 w=320 nf=48 m=1
XMN2D net19 iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=2 nf=1 m=1
XMNA net5 net4 net2 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=60 nf=12 m=1
XMNB gnc net19 net2 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=60 nf=12 m=1
XMNBP vbp iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=20 nf=4 m=1
XMNCB ncb ncb net10 VSS sky130_fd_pr__nfet_01v8 l=1.5 w=50 nf=5 m=1
XMNMA net5 net5 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=48 nf=6 m=1
XMNMB gnc net5 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=59 nf=6 m=1
XMNPC vpc iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=20 nf=4 m=1
XMNRBI net12 iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=2 nf=1 m=1
XMNRD net4 iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=2 nf=1 m=1
XMNRS VDD ncb net12 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=8 nf=2 m=1
XMNT1 net2 ntb VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=880 nf=55 m=1
XMNT2 net2 ntb VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=880 nf=55 m=1
XMNTAUX ntb iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=8 nf=2 m=1
XMO net1 gnc n2 VSS sky130_fd_pr__nfet_01v8 l=0.5 w=54 nf=9 m=1
XMOBN obias iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=80 nf=8 m=1
XMOBP obias obias VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=96 nf=24 m=1
XMOUT net16 net1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.15 w=120 nf=22 m=1
XMOUTC vout ncb net16 VSS sky130_fd_pr__nfet_01v8 l=0.15 w=120 nf=22 m=1
XMPA net8 net14 net20 VDD sky130_fd_pr__pfet_01v8 l=1 w=128 nf=16 m=1
XMPB gpc net6 net20 VDD sky130_fd_pr__pfet_01v8 l=1 w=128 nf=16 m=1
XMPB2 ncb net13 VDD VDD sky130_fd_pr__pfet_01v8 l=1.5 w=150 nf=10 m=1
XMPBP vbp vbp VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=96 nf=12 m=1
XMPCB net13 net13 VDD VDD sky130_fd_pr__pfet_01v8 l=1.5 w=150 nf=10 m=1
XMPDA pda pda VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=64 nf=16 m=1
XMPMA net8 net8 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=3 nf=1 m=1
XMPMB gpc net8 VSS VSS sky130_fd_pr__nfet_01v8 l=2 w=0.6 nf=1 m=1
XMPNTB ntb ntb VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=128 nf=16 m=1
XMPPC net18 net18 VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=20 nf=4 m=1
XMPRBI net9 pda VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=8 nf=2 m=1
XMPRS VSS vpc net9 VDD sky130_fd_pr__pfet_01v8 l=0.5 w=256 nf=32 m=1
XMPT net20 pda VDD VDD sky130_fd_pr__pfet_01v8 l=1 w=20 nf=4 m=1
XMREF iref iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=20 nf=4 m=1
XMTAIL net15 iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=92 nf=12 m=1
RCOMP net11 net1 700Ω
RINN net21 net15 100Ω
RINP net7 net15 100Ω
RN2D n2 net19 20kΩ
RNCB net10 VSS 4.8kΩ
RNRD net12 net4 20kΩ
RPC net18 vpc 1kΩ
.ends folded_cascode_ota
