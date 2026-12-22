v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -280 50 -260 50 {lab=vdd}
N -260 0 -260 50 {lab=vdd}
N -280 140 -240 140 {lab=0}
N -240 140 -240 170 {lab=0}
N -280 170 -240 170 {lab=0}
N -240 170 -130 170 {lab=0}
N -130 170 -130 190 {lab=0}
N -330 140 -320 140 {lab=vin}
N -330 50 -330 140 {lab=vin}
N -330 50 -320 50 {lab=vin}
N -350 220 -300 220 {lab=vin}
N -350 140 -350 220 {lab=vin}
N -350 140 -330 140 {lab=vin}
N -280 80 -280 110 {lab=vout}
N -290 280 -190 280 {lab=0}
N -190 170 -190 280 {lab=0}
N -160 -70 -160 -40 {lab=0}
N -290 -70 -160 -70 {lab=0}
N -300 280 -290 280 {lab=0}
N -290 -10 -260 -10 {lab=vdd}
N -260 -10 -260 -0 {lab=vdd}
N -280 20 -260 20 {lab=vdd}
C {arch_declarations.sym} -360 -150 0 0 {

signal AAA: std_logic;

}
C {sky130_fd_pr/pfet_01v8.sym} -300 50 0 0 {name=M1
W=2
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} -300 140 0 0 {name=M2
W=1
L=0.15
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {vsource.sym} -290 -40 2 0 {name=V1 value=1.8 savecurrent=false}
C {gnd.sym} -160 -40 0 0 {name=l1 lab=0}
C {gnd.sym} -130 190 0 0 {name=l2 lab=0}
C {vsource.sym} -300 250 0 0 {name=V2 value=0 savecurrent=false}
C {lab_pin.sym} -290 -10 0 0 {name=p1 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -280 90 0 0 {name=p2 sig_type=std_logic lab=vout}
C {lab_pin.sym} -350 220 0 0 {name=p3 sig_type=std_logic lab=vin
}
C {sky130_fd_pr/corner.sym} -590 70 0 0 {name=CORNER only_toplevel=false corner=tt}
C {code_shown.sym} -580 260 0 0 {name=SIM_DC only_toplevel=false value="
.dc V2 0 1.8 0.01
.control
run
plot v(vin) v(vout)
.endc
"}
