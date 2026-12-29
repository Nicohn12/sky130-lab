v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -140 -160 -90 -160 {lab=#net1}
N -30 -160 -20 -160 {lab=0}
N -20 -150 -20 -120 {lab=0}
N -140 -120 -20 -120 {lab=0}
N -20 -160 -20 -150 {lab=0}
N -560 -180 -560 -110 {lab=0}
N -610 -130 -560 -130 {lab=0}
N -500 -180 -500 -160 {lab=A}
N -500 -160 -440 -160 {lab=A}
N -500 -140 -500 -110 {lab=B}
N -500 -140 -440 -140 {lab=B}
N -460 -200 -460 -160 {lab=A}
N -460 -140 -460 -90 {lab=B}
N -140 -140 -120 -140 {lab=Y}
N -120 -140 -120 -80 {lab=Y}
C {nand2.sym} -290 -140 0 0 {name=x1}
C {sky130_fd_pr/corner.sym} -670 50 0 0 {name=CORNER only_toplevel=false corner=tt}
C {vsource.sym} -60 -160 3 0 {name=V1 value=1.8 savecurrent=false}
C {gnd.sym} -20 -120 0 0 {name=l1 lab=0}
C {vsource.sym} -530 -180 1 0 {name=V2 value="PULSE(0 1.8 0 50p 50p 5n 10n)" savecurrent=false}
C {vsource.sym} -530 -110 1 0 {name=V3 value="PULSE(0 1.8 0 50p 50p 10n 20n)" savecurrent=false}
C {gnd.sym} -610 -130 0 0 {name=l2 lab=0}
C {lab_pin.sym} -460 -90 0 0 {name=p2 sig_type=std_logic lab=B
}
C {lab_pin.sym} -120 -80 0 0 {name=p3 sig_type=std_logic lab=Y}
C {lab_pin.sym} -460 -200 0 0 {name=p4 sig_type=std_logic lab=A}
C {code_shown.sym} -420 70 0 0 {name=s1 only_toplevel=false value=".tran 10p 25n
.control
run
plot v(A)+4 v(B)+2 v(Y)
.endc"}
