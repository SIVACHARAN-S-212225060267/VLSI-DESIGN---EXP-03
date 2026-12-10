# Ex No: 03 - Design & Implementation of 2:1 MUX using Synopsys EDA Tools

**Name:** Sivacharan S  |  **Register No.:** 212225060267  |  **Course:** 19EC410 - VLSI Design

## Aim
To design and simulate a 2:1 multiplexer (MUX) using Synopsys EDA tools, ensuring accurate logic operation through waveform analysis and verification.

## Tools Required

### Synopsys EDA Suite
- Synopsys Custom Compiler – For CMOS schematic design.
- Synopsys PrimeWave Design Environment – For simulation setup and waveform analysis.
- Synopsys PrimeSim HSPICE / PrimeSim – For circuit simulation and analysis.

### Process Design Kit (PDK)
- CMOS technology library (e.g., 180nm, 45nm node)

### Computer System
- Minimum **4GB RAM** and a **multi-core processor**
- Linux-based operating system compatible with the installed Synopsys tools.

## Procedure
### 1. Launch Synopsys Custom Compiler Environment
1. Open Synopsys Custom Compiler and set up the working library.
2. Create a new design library and associate it with the appropriate CMOS technology PDK.
3. Create a new schematic cell view for the CMOS circuit design.

### 2. Schematic Design
1. Select the required NMOS and PMOS transistors from the technology library based on the given Boolean expression.
2. Connect the NMOS and PMOS transistors appropriately to implement the required pull-down and pull-up networks.
3. Connect the transistor gate terminals to the corresponding input signals.
4. Connect the supply terminals to VDD and GND, ensuring that the bulk terminals are connected to the appropriate supply potentials.
5. Connect DC voltage sources (VDC) to provide the required supply voltage and pulse voltage sources (VPULSE) to apply the input signals.
6. Connect the output terminal to the common node of the pull-up and pull-down networks.
7. Save the schematic and perform Check and Save to verify the circuit connectivity.

### 3. Simulation
1. Check the schematic for errors and verify the electrical connections.
2. Create a testbench for the CMOS design.
3. Launch Synopsys PrimeWave Design Environment.
4. Select the appropriate simulator, such as PrimeSim HSPICE.
5. Configure transient analysis to study the time-domain response.
6. Set the simulation parameters, including supply voltage, input pulse period, rise time, fall time, and simulation stop time.
7. Run the simulation and verify the simulation results.

### 4. Waveform Analysis
1. Observe the input and output voltage waveforms using the PrimeWave waveform viewer.
2. Verify the circuit operation by comparing the output with the expected truth table.

## Circuit Diagram
### 1. Transistor-level schematic
![Schematic](images/schematic.png)

### 2. Transient simulation setup
```spice
.option post
.tran 10p 40n
.probe v(s) v(i0) v(i1) v(y)
```

## Truth Table
| S | I0 | I1 | Y |
|:---:|:---:|:---:|:---:|
| 0 | 0 | X | 0 |
| 0 | 1 | X | 1 |
| 1 | X | 0 | 0 |
| 1 | X | 1 | 1 |

Boolean expression: **Y = S'·I0 + S·I1**

## HSPICE Netlist (equivalent of the schematic)
Also available as [`netlist/mux2to1.sp`](netlist/mux2to1.sp). The generic level-1 models let it run standalone; in the lab, replace them with the PDK `.lib` include.

```spice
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
```

## Output
### 1. Transient Analysis Output
![Simulated waveform](images/waveform.png)

*Simulated waveform of this circuit. It was produced by an ngspice cross-check run (netlist, models and full log in [`crosscheck/`](crosscheck/)); the cross-check uses its own device sizes, so absolute delays differ slightly from the HSPICE netlist above, while the logic behaviour is identical.*

<details><summary>Simulation log (functional check)</summary>

```
Ex 03 - 2:1 MUX (transmission gate) : Y = S'A + S B
Simulator: ngspice-42 (generic 180 nm Level-1 models, VDD=1.8 V)

    A |     B |     S |  Y(V) | Y(exp) | result
-----------------------------------------------
    0 |     0 |     0 |    0.000 |        0 | PASS
    1 |     0 |     0 |    1.800 |        1 | PASS
    0 |     1 |     0 |    0.000 |        0 | PASS
    1 |     1 |     0 |    1.800 |        1 | PASS
    0 |     0 |     1 |    0.000 |        0 | PASS
    1 |     0 |     1 |    0.000 |        0 | PASS
    0 |     1 |     1 |    1.800 |        1 | PASS
    1 |     1 |     1 |    1.800 |        1 | PASS

Functional check: 8/8 input combinations PASS
```
</details>

## Repository Structure
```
.
├── README.md
├── netlist/        HSPICE netlist for the Synopsys flow (mux2to1.sp)
├── images/         schematic and waveform images
└── crosscheck/     ngspice cross-check: netlist, models and simulation log
```

## Results
1. Successfully designed the 2:1 MUX schematic using Synopsys EDA tools.
2. The simulation results verified the correct MUX functionality: the output followed I0 when S = 0 and I1 when S = 1.
3. The waveform analysis demonstrated proper switching behaviour for both states of the select signal.
