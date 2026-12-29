# FPGA-4-bit-CPU
# Lab-5-4-Bit-CPU

**Verilog Digital Logic Lab | Sequential Circuits & FSM | 2026**  
**Project:** 4-Bit CPU with Control Unit, ALU, Bus, Registers, and 7-Segment Output

## Overview

Designed, simulated, and verified a 4-bit CPU in Verilog featuring a sequential finite state machine (FSM) control unit, 4-bit ALU (`ADD`, `OR`, `NOT`, `XOR`), shared data bus multiplexer, general/output registers (`R1`, `R2`, `Rout`), a clock divider for hardware observation, and a hex 7-segment display decoder.

The workflow included RTL design in Verilog, testbench verification (`tb_cpu_top`), Quartus synthesis/timing review notes, and debugging reset/clock-edge synchronization.

## System Architecture

**External Switches (`sw`) / `Rout` feedback → `bus` → `R1` / `R2` → `alu` → `Rout` → `hex7seg_af` (`hex0`)**

`control_unit` drives `bus_sel`, `en_r1`, `en_r2`, `en_rout`, and `alu_op` across states `S0`–`S9` (clamping at `S9` until `rst`), while `clock_divider` steps the hardware clock for human-visible state transitions.

## Design and Simulation

- Structured the top-level module (`top`) to connect `control_unit`, `bus`, `register` instances (`u_r1`, `u_r2`, `u_rout`), `alu`, and `hex7seg_af`.
- Implemented behavioral `always @(*)` combinational logic for `bus`, `alu`, and `hex7seg_af`, and `always @(posedge clk or posedge rst)` sequential logic for state and register updates.
- Verified multi-cycle execution across `S0`–`S9` and reset behavior in `tb_cpu_top` using test vectors `4'b1001` and `4'b0101`.

## Physical Implementation and Testing

Targeted FPGA/Quartus flow with a 50 MHz-style divider (`26'd24_999_999` toggle threshold) and `tb_cpu_top` RTL simulation (`1ns/1ps` timescale, 10 ns clock period).

### Verification Summary

| Metric | Result |
|---|---|
| Datapath width | **4-bit** (`sw`, `R1`, `R2`, `Rout`, `alu_y`) |
| FSM states | **10 states** (`S0`–`S9`, saturating at `S9`) |
| ALU operations | **4 ops** (`ADD`, `OR`, `NOT`, `XOR`) |
| Testbench vectors | `4'b1001` (9), `4'b0101` (5) |

The testbench checks `Rout` against expected per-state values and verifies synchronous/async-asserted reset back to `S0` and `4'b0000`.

## Engineering Challenges and Lessons

The main debugging issue was **reset synchronization and tool/licensing friction** (Questa licensing setup alongside Quartus). Ensuring registers and the FSM respond cleanly on the reset edge resolved stale state behavior.

Before committing to hardware or grading, double-check two RTL details in the appendix: `clock_divider` is defined in the appendix but not instantiated inside `top`, and `control_unit` `S1`–`S9` branches leave some control signals implicit (relying on top-of-block defaults, which is fine for synthesis if intentional, though explicit assignments are easier to audit).
