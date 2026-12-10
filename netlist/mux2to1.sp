* Ex 03 - 2:1 MUX in static CMOS : Y = S'.I0 + S.I1
* built as inverter(S) -> AOI22 -> output inverter
.option post
.param supply=1.8
* generic 180 nm level-1 models (replace with the PDK .lib include in the lab)
.model nmos1 nmos level=1 vto=0.45  kp=170u lambda=0.05 gamma=0.4 phi=0.8
.model pmos1 pmos level=1 vto=-0.45 kp=60u  lambda=0.05 gamma=0.4 phi=0.8

vdd vdd 0 'supply'
vs  s  0 pulse(0 'supply' 20n 100p 100p 20n 40n)
vi0 i0 0 pulse(0 'supply' 5n  100p 100p 5n  10n)
vi1 i1 0 pulse(0 'supply' 0   100p 100p 2.5n 5n)

* select inverter : sb = S'
mps sb s vdd vdd pmos1 w=2u l=0.18u
mns sb s 0   0   nmos1 w=1u l=0.18u

* AOI22 : yb = (I0.Sb + I1.S)'
mn1 yb i0 n1 0 nmos1 w=2u l=0.18u
mn2 n1 sb 0  0 nmos1 w=2u l=0.18u
mn3 yb i1 n2 0 nmos1 w=2u l=0.18u
mn4 n2 s  0  0 nmos1 w=2u l=0.18u
mp1 x  i0 vdd vdd pmos1 w=4u l=0.18u
mp2 x  sb vdd vdd pmos1 w=4u l=0.18u
mp3 yb i1 x   vdd pmos1 w=4u l=0.18u
mp4 yb s  x   vdd pmos1 w=4u l=0.18u

* output inverter : y = yb'
mpo y yb vdd vdd pmos1 w=2u l=0.18u
mno y yb 0   0   nmos1 w=1u l=0.18u
cl  y 0 10f

.tran 10p 40n
.probe v(s) v(i0) v(i1) v(y)
.end
