v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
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
C {vsource.sym} -290 -40 2 0 {name=V1 value=3 savecurrent=false}
C {gnd.sym} -160 -40 0 0 {name=l1 lab=0}
C {gnd.sym} -130 190 0 0 {name=l2 lab=0}
C {gnd.sym} -110 110 0 0 {name=l3 lab=0}
C {gnd.sym} -440 30 0 0 {name=l4 lab=0}
C {vsource.sym} -300 250 2 0 {name=V2 value=3 savecurrent=false}
C {lab_pin.sym} -560 170 0 0 {name=p1 sig_type=std_logic lab=xxx}
C {lab_pin.sym} -530 170 0 0 {name=p2 sig_type=std_logic lab=xxx}
C {lab_pin.sym} -300 220 0 0 {name=p3 sig_type=std_logic lab=xxx}
