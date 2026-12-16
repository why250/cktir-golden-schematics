
.subckt dut VDD VSS VBPT VINP VINN VOUTP VOUTN VCM PHIA PHIB PHIC PHIEN1
.model ideal_switch SW(RON=1 ROFF=1e12 VT=0.5 VH=0)
CBN2 net14 net5 1p
CBN2L net2 net32 1p
CBN3 net4 VSS 1p
CBN3L net11 VSS 1p
CBP2 net14 net9 1p
CBP2L net2 net35 1p
CBP3 VDD net8 1p
CBP3L VDD net13 1p
CDC net21 VSS 1p
CF net37 net14 1p
CFB1 VOUTN VCMFB 1p
CFB2 VCMFB VOUTP 1p
IB net23 VSS DC 40u
IN3 VDD net20 DC 40u
IN3L VDD net36 DC 40u
INL VDD net18 DC 40u
INLL VDD net33 DC 40u
INR net26 VSS DC 40u
INRL net39 VSS DC 40u
IP3 net34 VSS DC 40u
IP3L net17 VSS DC 40u
IPR VDD net19 DC 40u
IPRL VDD net29 DC 40u
IPT net25 VSS DC 40u
IPTL net30 VSS DC 40u
XMN1A net2 VINP net1 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=16 nf=4 m=1
XMN1B net14 VINN net1 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=16 nf=4 m=1
XMN2 net15 net5 VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=16 nf=4 m=1
XMN2L net31 net32 VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=16 nf=4 m=1
XMN3 net10 net15 VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=64 nf=16 m=1
XMN3L net7 net31 VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=64 nf=16 m=1
XMNB net6 net4 net15 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=16 nf=4 m=1
XMNB1 net0 VBN1 VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=16 nf=4 m=1
XMNBL net27 net11 net31 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=16 nf=4 m=1
XMNF net0 VCMFB VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=16 nf=4 m=1
XMNR1 VBN1 VBN1 net24 VSS sky130_fd_pr__nfet_01v8 l=0.25 w=16 nf=4 m=1
XMNR2 net24 VCM VSS VSS sky130_fd_pr__nfet_01v8 l=0.25 w=16 nf=4 m=1
XMP1A net2 VINP net12 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=32 nf=8 m=1
XMP1B net14 VINN net12 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=32 nf=8 m=1
XMP2 net6 net9 VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=32 nf=8 m=1
XMP2L net27 net35 VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=32 nf=8 m=1
XMP3 net16 net6 VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=128 nf=32 m=1
XMP3L net3 net27 VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=128 nf=32 m=1
XMPA1 net22 net23 VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=32 nf=8 m=1
XMPA2 net23 VCM net22 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=32 nf=8 m=1
XMPB net15 net8 net6 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=32 nf=8 m=1
XMPBL net31 net13 net27 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=32 nf=8 m=1
XMPR1 net38 net23 VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=32 nf=8 m=1
XMPR2 VBN1 VCM net38 VDD sky130_fd_pr__pfet_01v8 l=0.25 w=32 nf=8 m=1
XMPT net28 VBPT VDD VDD sky130_fd_pr__pfet_01v8 l=0.25 w=32 nf=8 m=1
SA5 VCMFB net21 PHIA VSS ideal_switch
SAN net10 VOUTP PHIA VSS ideal_switch
SANL net7 VOUTN PHIA VSS ideal_switch
SAP net16 VOUTP PHIA VSS ideal_switch
SAPL net3 VOUTN PHIA VSS ideal_switch
SBF net2 net37 PHIB VSS ideal_switch
SC1 VOUTN VCM PHIC VSS ideal_switch
SC2 VOUTP VCM PHIC VSS ideal_switch
SC3 VCMFB VBN1 PHIC VSS ideal_switch
SEN1 net28 net12 PHIEN1 VSS ideal_switch
SEN2 net0 net1 PHIEN1 VSS ideal_switch
SN1 net5 net15 PHIB VSS ideal_switch
SN1L net32 net31 PHIB VSS ideal_switch
SN2 net15 net18 PHIB VSS ideal_switch
SN2L net31 net33 PHIB VSS ideal_switch
SN3 net19 net6 PHIB VSS ideal_switch
SN3L net29 net27 PHIB VSS ideal_switch
SN4 net10 net20 PHIB VSS ideal_switch
SN4L net7 net36 PHIB VSS ideal_switch
SN5 net4 net10 PHIB VSS ideal_switch
SN5L net11 net7 PHIB VSS ideal_switch
SP1 net9 net6 PHIB VSS ideal_switch
SP1L net35 net27 PHIB VSS ideal_switch
SP2 net6 net25 PHIB VSS ideal_switch
SP2L net27 net30 PHIB VSS ideal_switch
SP3 net26 net15 PHIB VSS ideal_switch
SP3L net39 net31 PHIB VSS ideal_switch
SP4 net16 net34 PHIB VSS ideal_switch
SP4L net3 net17 PHIB VSS ideal_switch
SP5 net8 net16 PHIB VSS ideal_switch
SP5L net13 net3 PHIB VSS ideal_switch
.ends dut
