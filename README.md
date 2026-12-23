# CMOS Inverter Design & Characterization (SPICE)

## Objective
Designed and simulated a CMOS inverter using SPICE to analyze Voltage Transfer Characteristics (VTC), switching threshold ($V_M$), and transient response with a capacitive load.

## Design Parameters
- **Supply Voltage ($V_{DD}$):** 1.8 V
- **NMOS:** Level 1, $V_{TO} = 0.7\text{ V}$, $W = 1\,\mu\text{m}$, $L = 0.18\,\mu\text{m}$
- **PMOS:** Level 1, $V_{TO} = -0.7\text{ V}$, $W = 2.2\,\mu\text{m}$, $L = 0.18\,\mu\text{m}$
- **Load Capacitance ($C_L$):** 10 fF
- **Sizing Rationale:** $W_p/W_n = 2.2$ chosen to balance hole vs. electron mobility and achieve a symmetric switching threshold near $V_{DD}/2$ (0.9 V).

## Simulations & Results
1. **DC Sweep Analysis (`.dc VIN 0 1.8 0.01`):**
   - Verified rail-to-rail output swing (0 V to 1.8 V).
   - Switching threshold $V_M \approx 0.9\text{ V}$ ($V_{DD}/2$).
2. **Transient Analysis (`.tran 0.05n 25n`):**
   - Verified logic inversion with a pulse input (0 V – 1.8 V, 10 ns period).
   - Observed finite rise/fall transition times and propagation delay caused by the 10 fF capacitive load.

## Tools Used
- SPICE-Online (ngspice)
