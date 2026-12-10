# VLSI-DESIGN-EXP-03

# Ex No: 03 - Design and Implementation of a 2:1 MUX using Synopsys EDA Tools

**Name:** Sivacharan S &nbsp;|&nbsp; **Reg. No:** 212225060267 &nbsp;|&nbsp; **Course:** VLSI Design Laboratory (B.E. ECE, Saveetha Engineering College)

## Aim
To design and simulate a 2:1 multiplexer using CMOS transmission gates in Synopsys EDA tools and verify the logic through waveform analysis.

## Tools Required

### Synopsys EDA Suite
- Synopsys Custom Compiler – CMOS schematic design.
- Synopsys PrimeWave Design Environment – simulation setup and waveform analysis.
- Synopsys PrimeSim HSPICE / PrimeSim – circuit simulation.

### Process Design Kit (PDK)
- CMOS technology library (e.g. 180 nm / 45 nm node).

### Computer System
- Minimum **4 GB RAM**, multi-core processor, Linux OS compatible with the Synopsys tools.

### Cross-check used for the results in this repository
- `ngspice-42` with the generic 180 nm Level-1 models in `models.inc` (VDD = 1.8 V). The netlist is plain SPICE, so it can be run unchanged in PrimeSim HSPICE after pointing `.include` to the PDK models.

## Circuit description
Y = S'·A + S·B. Two CMOS transmission gates (TG) are used; an inverter generates S' (Sb).

| Device | Type | Terminals (D, G, S) | Role |
|---|---|---|---|
| Mn1 / Mp1 | NMOS / PMOS | NMOS gate = Sb, PMOS gate = S, passes A | TG1 – ON when S = 0 |
| Mn2 / Mp2 | NMOS / PMOS | NMOS gate = S, PMOS gate = Sb, passes B | TG2 – ON when S = 1 |
| Mni / Mpi | NMOS / PMOS | input S, output Sb | select inverter |

## Truth table
| S | A | B | Y |
|---|---|---|---|
| 0 | 0 | X | 0 |
| 0 | 1 | X | 1 |
| 1 | X | 0 | 0 |
| 1 | X | 1 | 1 |

## Procedure

### 1. Launch Synopsys Custom Compiler
1. Open Synopsys Custom Compiler and set up the working library.
2. Create a new design library and attach the CMOS technology PDK.
3. Create a new schematic cell view for the design.

### 2. Schematic design
1. Build the select inverter (PMOS + NMOS) to generate `Sb` from `S`.
2. Build TG1 (NMOS gate = Sb, PMOS gate = S) between input `A` and output `Y`.
3. Build TG2 (NMOS gate = S, PMOS gate = Sb) between input `B` and output `Y`.
4. Bulk of NMOS to GND, bulk of PMOS to VDD; add VDC, three VPULSE sources (A, B, S) and a load capacitor on `Y`.

### 3. Simulation
1. Check and save the schematic; verify the electrical connections.
2. Create a testbench (VDC supply + VPULSE sources, load capacitor on the output).
3. Launch PrimeWave Design Environment and select PrimeSim HSPICE.
4. Configure **transient analysis** (stop time, rise/fall time, pulse width and period as in the netlist).
5. Run the simulation and view the waveforms.

### 4. Command used for the cross-check
```
ngspice -b -o sim.log mux2to1.sp
```

## Files
| File | Description |
|---|---|
| `mux2to1.sp` | SPICE netlist / testbench of the circuit |
| `models.inc` | generic 180 nm MOS models |
| `simulation_output.txt` | simulation report (same as below) |

## Output (transient analysis)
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

Digital waveform (1 ns per character, ▔ = logic 1, ▁ = logic 0)
    A ▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔
    B ▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔
    S ▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔
    Y ▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▁▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔▔
```

### Simulated waveform
![Simulated waveform](images/waveform.png)

*Generated from the simulation data in this repository (`simulation_output.txt`, ngspice).*

## Results
1. The 2:1 MUX was designed with CMOS transmission gates in Synopsys EDA tools.
2. The output follows A when S = 0 and B when S = 1 for all 8 combinations (8/8 PASS), with full-swing 0 V / 1.8 V levels.
