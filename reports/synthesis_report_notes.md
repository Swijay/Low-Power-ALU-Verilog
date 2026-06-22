# Synthesis Report Notes

## Purpose

This file explains the synthesis report of the Low-Power ALU design.

## Expected Synthesis Output

After synthesis, the tool generates reports such as:

- Utilization report
- Timing report
- Power report
- Logic optimization report

## Utilization Report

The utilization report shows how many FPGA resources are used.

Expected resources:

- LUTs for arithmetic and logic operations
- I/O pins for operands, opcode, enable, low_power_mode, result, and flags
- Very few or no flip-flops because this ALU is combinational

## Timing Report

The timing report shows whether the design meets timing constraints.

Since this ALU is combinational, the main delay comes from:

- Adder logic
- Subtractor logic
- Mux selection logic
- Flag generation logic

## Power Report

The power report estimates the power consumption of the design.

The design uses operand isolation:

```verilog
assign A_iso = enable ? A : {WIDTH{1'b0}};
assign B_iso = enable ? B : {WIDTH{1'b0}};