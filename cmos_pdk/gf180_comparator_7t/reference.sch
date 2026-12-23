v {xschem version=3.4.8 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {7-transistor CMOS comparator (design: Maria Zerva) - GF180MCU gf180mcuD, 3.3 V devices} -360 -310 0 0 0.4 0.4 {}
T {vout high when vin > vref; M7 (gate at vss) biases the M5 diode, M6 mirrors it as tail source} -360 -280 0 0 0.3 0.3 {}
N -360 -240 -260 -240 {lab=vdd}
N -260 -240 -220 -240 {lab=vdd}
N -220 -240 -40 -240 {lab=vdd}
N -40 -240 0 -240 {lab=vdd}
N 0 -240 220 -240 {lab=vdd}
N 220 -240 260 -240 {lab=vdd}
N -360 260 -340 260 {lab=vss}
N -340 260 -260 260 {lab=vss}
N -260 260 -220 260 {lab=vss}
N -220 260 0 260 {lab=vss}
N 0 260 80 260 {lab=vss}
N 80 260 140 260 {lab=vss}
N 140 260 260 260 {lab=vss}
N -260 -240 -260 -170 {lab=vdd}
N -220 -240 -220 -140 {lab=vdd}
N -260 -140 -220 -140 {lab=vdd}
N -300 -140 -340 -140 {lab=vss}
N -340 -140 -340 260 {lab=vss}
N -260 -110 -260 100 {lab=vbias}
N -260 100 -260 120 {lab=vbias}
N -260 100 -320 100 {lab=vbias}
N -320 100 -320 150 {lab=vbias}
N -320 150 -300 150 {lab=vbias}
N -260 180 -260 260 {lab=vss}
N -260 150 -220 150 {lab=vss}
N -220 150 -220 260 {lab=vss}
N -260 100 40 100 {lab=vbias}
N 40 100 40 150 {lab=vbias}
N -40 -240 -40 -170 {lab=vdd}
N 0 -240 0 -140 {lab=vdd}
N -40 -140 0 -140 {lab=vdd}
N -40 -110 -40 -70 {lab=n1}
N -40 -70 -40 0 {lab=n1}
N -40 -70 -100 -70 {lab=n1}
N -100 -70 -100 -140 {lab=n1}
N -100 -140 -80 -140 {lab=n1}
N -40 -70 180 -70 {lab=n1}
N 180 -70 180 -140 {lab=n1}
N 220 -240 220 -170 {lab=vdd}
N 260 -240 260 -140 {lab=vdd}
N 220 -140 260 -140 {lab=vdd}
N 220 -110 220 -50 {lab=vout}
N 220 -50 220 0 {lab=vout}
N 220 -50 300 -50 {lab=vout}
N -160 30 -80 30 {lab=vin}
N -40 30 0 30 {lab=vss}
N 0 30 0 260 {lab=vss}
N -40 60 -40 90 {lab=tail}
N -40 90 80 90 {lab=tail}
N 120 30 180 30 {lab=vref}
N 220 30 260 30 {lab=vss}
N 260 30 260 260 {lab=vss}
N 220 60 220 90 {lab=tail}
N 220 90 80 90 {lab=tail}
N 80 90 80 120 {lab=tail}
N 80 180 80 260 {lab=vss}
N 80 150 140 150 {lab=vss}
N 140 150 140 260 {lab=vss}
C {symbols/pfet_03v3.sym} -60 -140 0 0 {name=M1
L=2u
W=4u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {symbols/pfet_03v3.sym} 200 -140 0 0 {name=M2
L=2u
W=4u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {symbols/nfet_03v3.sym} -60 30 0 0 {name=M3
L=1u
W=4u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {symbols/nfet_03v3.sym} 200 30 0 0 {name=M4
L=1u
W=4u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {symbols/nfet_03v3.sym} -280 150 0 0 {name=M5
L=2u
W=2u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {symbols/nfet_03v3.sym} 60 150 0 0 {name=M6
L=2u
W=2u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {symbols/pfet_03v3.sym} -280 -140 0 0 {name=M7
L=20u
W=0.5u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {iopin.sym} -360 -240 0 0 {name=p1 lab=vdd}
C {iopin.sym} -360 260 0 0 {name=p2 lab=vss}
C {ipin.sym} -160 30 0 0 {name=p3 lab=vin}
C {ipin.sym} 120 30 0 0 {name=p4 lab=vref}
C {opin.sym} 300 -50 0 0 {name=p5 lab=vout}
