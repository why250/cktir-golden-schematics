
.subckt cmfb_amp_bp vdd VSS vsense vocm vbn vctrl
CCM vdd vctrl 100fF
XMC1 net2 vsense net1 VSS sky130_fd_pr__nfet_01v8_lvt l=0.5 w=24 nf=4 m=1
XMC2 vctrl vocm net0 VSS sky130_fd_pr__nfet_01v8_lvt l=0.5 w=24 nf=4 m=1
XMCL1 net2 net2 vdd vdd sky130_fd_pr__pfet_01v8 l=1 w=40 nf=5 m=1
XMCL2 vctrl vctrl vdd vdd sky130_fd_pr__pfet_01v8 l=1 w=40 nf=5 m=1
XMCTA net1 vbn VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=8 nf=2 m=1
XMCTB net0 vbn VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=8 nf=2 m=1
RCM net0 net1 5kΩ
.ends cmfb_amp_bp

.subckt cmfb_amp vdd VSS vsense vocm vbn vctrl
CCM vdd vctrl 500fF
XMC1 net1 vsense net0 VSS sky130_fd_pr__nfet_01v8_lvt l=0.5 w=24 nf=4 m=1
XMC2 vctrl vocm net2 VSS sky130_fd_pr__nfet_01v8_lvt l=0.5 w=24 nf=4 m=1
XMCL1 net1 net1 vdd vdd sky130_fd_pr__pfet_01v8 l=1 w=48 nf=4 m=1
XMCL2 vctrl vctrl vdd vdd sky130_fd_pr__pfet_01v8 l=1 w=48 nf=4 m=1
XMCTA net0 vbn VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=8 nf=2 m=1
XMCTB net2 vbn VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=8 nf=2 m=1
RCM net2 net0 5kΩ
.ends cmfb_amp

.subckt gmc_core_bp vdd VSS inp inn vbn outn outp vctrl
XMA outn inp net1 VSS sky130_fd_pr__nfet_01v8_lvt l=0.5 w=96 nf=8 m=1
XMB outp inn net0 VSS sky130_fd_pr__nfet_01v8_lvt l=0.5 w=96 nf=8 m=1
XMLA outn vctrl vdd vdd sky130_fd_pr__pfet_01v8 l=1 w=124 nf=10 m=1
XMLB outp vctrl vdd vdd sky130_fd_pr__pfet_01v8 l=1 w=124 nf=10 m=1
XMTA net1 vbn VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=16 nf=2 m=1
XMTB net0 vbn VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=16 nf=2 m=1
RDEG net0 net1 19.1kΩ
.ends gmc_core_bp

.subckt gmc_core vdd VSS inp inn vbn outn outp vctrl
XMA outn inp net1 VSS sky130_fd_pr__nfet_01v8_lvt l=0.5 w=96 nf=8 m=1
XMB outp inn net0 VSS sky130_fd_pr__nfet_01v8_lvt l=0.5 w=96 nf=8 m=1
XMLA outn vctrl vdd vdd sky130_fd_pr__pfet_01v8 l=1 w=96 nf=8 m=1
XMLB outp vctrl vdd vdd sky130_fd_pr__pfet_01v8 l=1 w=96 nf=8 m=1
XMTA net1 vbn VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=16 nf=2 m=1
XMTB net0 vbn VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=16 nf=2 m=1
RDEG net0 net1 19.1kΩ
.ends gmc_core

.subckt gmc_sink VSS inp inn vbn outn outp
XMA outn inp net1 VSS sky130_fd_pr__nfet_01v8_lvt l=0.5 w=96 nf=8 m=1
XMB outp inn net0 VSS sky130_fd_pr__nfet_01v8_lvt l=0.5 w=96 nf=8 m=1
XMTA net1 vbn VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=16 nf=2 m=1
XMTB net0 vbn VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=16 nf=2 m=1
RDEG net0 net1 8kΩ
.ends gmc_sink

.subckt fd_ota_c_biquad vdd VSS iref vinp vinn voutp voutn vbpp vbpn vocm
C1N vbpn VSS 8pF
C1P vbpp VSS 8pF
C2N voutn VSS 4pF
C2P voutp VSS 4pF
XMREF iref iref VSS VSS sky130_fd_pr__nfet_01v8 l=1 w=16 nf=2 m=1
RS1A vbpp sense1 1MegΩ
RS1B sense1 vbpn 1MegΩ
RS2A voutp sense2 1MegΩ
RS2B sense2 voutn 1MegΩ
XCM1 vdd VSS sense1 vocm iref vc1 cmfb_amp_bp
XCM2 vdd VSS sense2 vocm iref vc2 cmfb_amp
XGB vdd VSS voutp voutn iref vbpp vbpn vc1 gmc_core_bp
XGF vdd VSS vbpp vbpn iref voutn voutp vc2 gmc_core
XGIN vdd VSS vinp vinn iref vbpn vbpp vc1 gmc_core_bp
XGQ VSS vbpp vbpn iref vbpp vbpn gmc_sink
.ends fd_ota_c_biquad
