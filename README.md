# Verilog-1bit-Register

## LAB6: Implement 1-bit Register

### Introduction
This repository contains the RTL design and testbench for LAB6. The project was simulated and verified using EDA Playground.

### Tasks
1. Use behavior model to write Verilog code for 1-bit register.
2. Use the provided testbench to simulate and check that two designs of 1-bit register are equivalent.
3. Understand Verilog code on structural model of 1-bit register.

### Exit Criteria
The lab is considered done when there is no message "Test Failed" in the simulation log file.

### Files Included
* `REG1_ARCH_MODEL.sv`: Contains the Verilog code for the 1-bit register using structural modeling.
* `REG1_BEH_MODEL.sv`: Contains the Verilog code for the 1-bit register using behavioral modeling.
* `design.sv`: Top-level design file.
* `testbench.sv`: Contains the testbench to simulate and compare the two designs.

### Design Architecture
The 1-bit register is built from a D Flip-Flop with additional control signals:
### Simulation Waveform
Below is the simulation result from EPWave, verifying that the implementation is correct:

![Waveform](waveform.png)
