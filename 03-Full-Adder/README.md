# Project 03: Full Adder Using Verilog

## 1. Overview
A Full Adder is a combinational logic circuit that adds three 1-bit binary inputs and produces a Sum and Carry output.

## 2. Inputs and Outputs

**Inputs**
- A: First binary input
- B: Second binary input
- Cin: Carry input

**Outputs**
- SUM: Result bit
- Cout: Carry output

## 3. Boolean Expressions

**Sum:**

SUM = A XOR B XOR Cin

**Carry:**

Cout = (A AND B) OR (B AND Cin) OR (A AND Cin)

## 4. Truth Table

| A | B | Cin | SUM | Cout |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 1 |
| 1 | 1 | 0 | 0 | 1 |
| 1 | 1 | 1 | 1 | 1 |

## 5. Tools Used
- Ubuntu Linux
- Visual Studio Code
- Verilog HDL
- Icarus Verilog
- GTKWave

## 6. Simulation

Compile:

```bash
iverilog -o simulation/full_adder.vvp rtl/full_adder.v testbench/full_adder_tb.v
```

Run:

```bash
vvp simulation/full_adder.vvp
```

View waveform:

```bash
gtkwave simulation/full_adder.vcd
```

## 7. Verification Results

All eight possible input combinations were tested.

**Status: PASS**

The simulated SUM and Cout outputs matched the expected truth table.
```text
A B Cin | SUM Cout
0 0  0  |  0    0
0 0  1  |  1    0
0 1  0  |  1    0
0 1  1  |  0    1
1 0  0  |  1    0
1 0  1  |  0    1
1 1  0  |  0    1
1 1  1  |  1    1
```
## 8. Waveform

![Full Adder GTKWave Simulation](results/full_adder_waveform.png)

## 9. Learning Outcomes
- Understood Full Adder operation.
- Implemented combinational logic using Verilog.
- Developed a testbench to verify all input combinations.
- Simulated and inspected waveforms using GTKWave.