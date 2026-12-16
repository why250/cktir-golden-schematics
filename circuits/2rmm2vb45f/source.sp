
.subckt scdac_unit vdd vss bit nbit bot
XDN nbit bit vss vss sky130_fd_pr__nfet_01v8 l=0.15 w=0.6 nf=1
XDP nbit bit vdd vdd sky130_fd_pr__pfet_01v8 l=0.15 w=1.2 nf=1
XSN bot nbit vss vss sky130_fd_pr__nfet_01v8 l=0.15 w=2 nf=1
XSP bot nbit vdd vdd sky130_fd_pr__pfet_01v8 l=0.15 w=4 nf=2
.ends scdac_unit

.subckt switched_capacitor_dac_6bit vdd vss reset b0 b1 b2 b3 b4 b5 vout
C0 vout bot0 16f
C1 vout bot1 32f
C2 vout bot2 64f
C3 vout bot3 128f
C4 vout bot4 256f
C5 vout bot5 512f
CDUMMY vout vss 16f
XRESET vout reset vss vss sky130_fd_pr__nfet_01v8 l=0.3 w=2 nf=2
XU0 vdd vss b0 nb0 bot0 scdac_unit
XU1 vdd vss b1 nb1 bot1 scdac_unit
XU2 vdd vss b2 nb2 bot2 scdac_unit
XU3 vdd vss b3 nb3 bot3 scdac_unit
XU4 vdd vss b4 nb4 bot4 scdac_unit
XU5 vdd vss b5 nb5 bot5 scdac_unit
.ends switched_capacitor_dac_6bit
