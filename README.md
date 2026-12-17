# Verilog ALU Design

A 16-bit Arithmetic Logic Unit (ALU) designed and verified in Verilog HDL. The ALU performs arithmetic and logical operations on two 16-bit inputs, selected by a 3-bit opcode, and is verified with a dedicated testbench covering every opcode. Simulation and waveform analysis were done in **ModelSim**.

## Overview

The ALU is a purely combinational design. Based on the value of the 3-bit `Op` input, it computes one of the supported operations on inputs `A` and `B` and drives the result on `alu_out`. The design is written in a clean, synthesizable style using a single `always @(*)` block with a `case` statement.

## Operations

| Opcode (`Op`) | Operation | Description |
|:-------------:|:---------:|-------------|
| `3'b000` | Zero | Output forced to `16'b0` |
| `3'b001` | Addition | `alu_out = A + B` |
| `3'b010` | Subtraction | `alu_out = A - B` |
| `3'b011` | AND | `alu_out = A & B` |
| `3'b100` | OR | `alu_out = A \| B` |
| `3'b101` | NOT A | `alu_out = ~A` |
| `3'b110` | NOT B | `alu_out = ~B` |
| `3'b111` | Zero | Output forced to `16'b0` |

Any undefined opcode defaults to `16'b0`, so the output is always well-defined and latch-free.

## Module Interface

```verilog
module alu(A, B, Op, alu_out);
```

| Port | Direction | Width | Description |
|------|-----------|-------|-------------|
| `A` | Input | 16 bits | First operand |
| `B` | Input | 16 bits | Second operand |
| `Op` | Input | 3 bits | Operation select (opcode) |
| `alu_out` | Output | 16 bits | Result of the selected operation |

## Repository Contents

| File | Description |
|------|-------------|
| `ALU.v` | RTL design of the 16-bit ALU |
| `ALU_tb.v` | Testbench that exercises all 8 opcodes |
| `images/` | ModelSim screenshots — waveform, design code and testbench code |
| `README.md` | This file |

## Verification

The design was simulated and verified in **ModelSim**. The testbench (`ALU_tb.v`, module `TB`) instantiates the ALU and applies every opcode one at a time with `A = 16'd25` and `B = 16'd10`, holding each stimulus for 10 time units so the result of each operation can be inspected on the ModelSim waveform.

Expected results:

| Opcode | Operation | Expected `alu_out` |
|:------:|-----------|:------------------:|
| `000` | Zero | 0 |
| `001` | 25 + 10 | 35 |
| `010` | 25 − 10 | 15 |
| `011` | 25 & 10 | 8 |
| `100` | 25 \| 10 | 27 |
| `101` | ~25 | 65510 |
| `110` | ~10 | 65525 |
| `111` | Zero | 0 |

## Simulation Screenshots

### Waveform — ModelSim

![ALU waveform in ModelSim](images/waveform.png)

This is the ModelSim waveform from the simulation run. Inputs `A = 25` and `B = 10` are held constant while the opcode `Op` steps through all 8 values (0 to 7), changing every 10 time units. The output `alu_out` responds with **0, 35, 15, 8, 27, 65510, 65525, 0** — exactly the expected results for Zero, Addition (25 + 10), Subtraction (25 − 10), AND, OR, NOT A, NOT B and Zero. Every operation is verified correct on the waveform.

### ALU Design Code

![ALU design code in ModelSim](images/alu-code.png)

This shows the ALU RTL code (`ALU.v`) in the ModelSim editor. The module `alu` takes two 16-bit inputs `A` and `B`, a 3-bit opcode `Op`, and produces the 16-bit output `alu_out`. Inside a combinational `always @(*)` block, a `case (Op)` statement selects which operation to perform — addition, subtraction, AND, OR, NOT A or NOT B — and the `default` branch drives the output to zero so the design stays latch-free.

### Testbench Code

![Testbench code in ModelSim](images/testbench-code.png)

This shows the testbench (`ALU_tb.v`). The module `TB` instantiates the ALU as `a1` and, inside an `initial` block, applies each opcode one at a time with `A = 16'd25` and `B = 16'd10`. A `#10` delay after every test case keeps each operation separate on the waveform, so the result of every opcode can be checked individually.

## How to Simulate (ModelSim)

```tcl
vlib work
vlog ALU.v ALU_tb.v
vsim work.TB
add wave *
run -all
```

## Tools Used

- **Language:** Verilog HDL
- **Simulation:** ModelSim
- **Waveform viewing:** ModelSim / GTKWave

## Author

**Tanishq Kumar**
BTech Electronics Engineering (IoT), J.C. Bose University of Science and Technology, YMCA, Faridabad

## Full Screenshots

![Waveform (full screenshot)](images/waveform-full.png)

![ALU code (full screenshot)](images/alu-code-full.png)

![Testbench code (full screenshot)](images/testbench-code-full.png)
