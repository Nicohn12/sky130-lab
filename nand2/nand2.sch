v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 4 90 -40 100 -30 {}
N 110 -20 110 80 {lab=Y}
N 110 -20 260 -20 {lab=Y}
N 110 -50 120 -50 {lab=VDD}
N 120 -80 120 -50 {lab=VDD}
N 110 -80 120 -80 {lab=VDD}
N 110 -100 110 -80 {lab=VDD}
N 250 -50 260 -50 {lab=VDD}
N 250 -80 250 -50 {lab=VDD}
N 250 -80 260 -80 {lab=VDD}
N 250 -100 250 -80 {lab=VDD}
N 110 -100 250 -100 {lab=VDD}
N 180 -120 180 -100 {lab=VDD}
N 110 140 110 190 {lab=#net1}
N 110 110 160 110 {lab=GND}
N 160 110 160 220 {lab=GND}
N 110 220 160 220 {lab=GND}
N 70 -50 70 110 {lab=A}
N 40 110 70 110 {lab=A}
N 40 220 70 220 {lab=B}
N 110 220 110 250 {lab=GND}
N 300 -50 300 260 {lab=B}
N 60 260 300 260 {lab=B}
N 60 220 60 260 {lab=B}
N 110 250 110 280 {lab=GND}
N 110 30 340 30 {lab=Y}
C {sky130_fd_pr/pfet_01v8.sym} 280 -50 0 1 {name=M1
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
C {sky130_fd_pr/pfet_01v8.sym} 90 -50 0 0 {name=M2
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
C {sky130_fd_pr/nfet_01v8.sym} 90 110 0 0 {name=M3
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
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 90 220 0 0 {name=M4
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
model=nfet_01v8
spiceprefix=X
}
C {ipin.sym} 40 110 0 0 {name=p1 lab=A}
C {ipin.sym} 40 220 0 0 {name=p2 lab=B}
C {opin.sym} 340 30 0 0 {name=p3 lab=Y
}
C {opin.sym} 110 280 0 0 {name=p4 lab=GND
}
C {opin.sym} 180 -120 0 0 {name=p5 lab=VDD}
