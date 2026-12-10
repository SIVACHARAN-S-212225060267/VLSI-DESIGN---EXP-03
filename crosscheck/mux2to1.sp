* Ex 03 - 2:1 MUX using CMOS transmission gates : Y = S'.A + S.B
.include models.inc
.param VDD=1.8 Wn=0.9u Wp=2.7u L=0.18u
Vdd vdd 0 DC {VDD}
Va a 0 PULSE(0 {VDD} 10n 0.1n 0.1n 9.9n 20n)
Vb b 0 PULSE(0 {VDD} 20n 0.1n 0.1n 19.9n 40n)
Vs s 0 PULSE(0 {VDD} 40n 0.1n 0.1n 39.9n 80n)
* select inverter (Sb = S')
Mpi sb s vdd vdd PMOS180 W={Wp} L={L}
Mni sb s 0   0   NMOS180 W={Wn} L={L}
* TG1 : passes A to Y when S=0   (NMOS gate=Sb, PMOS gate=S)
Mn1 y sb a 0   NMOS180 W={Wn} L={L}
Mp1 y s  a vdd PMOS180 W={Wp} L={L}
* TG2 : passes B to Y when S=1   (NMOS gate=S, PMOS gate=Sb)
Mn2 y s  b 0   NMOS180 W={Wn} L={L}
Mp2 y sb b vdd PMOS180 W={Wp} L={L}
Cl y 0 20f
.control
 set wr_singlescale
 tran 0.01n 80n
 wrdata tran.dat v(a) v(b) v(s) v(y)
 quit
.endc
.end
