* CMOS Inverter DC & Transient Analysis
.model NMOS_MOD NMOS (Level=1 VTO=0.7 KP=110u W=1u L=0.18u)
.model PMOS_MOD PMOS (Level=1 VTO=-0.7 KP=50u W=2.2u L=0.18u)

* Supply Voltage (VDD = 1.8V)
VDD vdd 0 DC 1.8

* Input Voltage (Transient analysis kosam PULSE)
VIN in 0 PULSE(0 1.8 1n 0.1n 0.1n 5n 10n)

* Transistors: Mname Drain Gate Source Body Model
MP out in vdd vdd PMOS_MOD
MN out in 0 0 NMOS_MOD

* Load Capacitance (output node)
CL out 0 10f

* Analysis Commands (Okate saari okati run cheyandi)
.dc VIN 0 1.8 0.01
* .tran 0.05n 25n

.end
