# Low-Power ALU Design using Verilog

## 1. Project Objective

The objective of this project is to design and verify a parameterized Low-Power Arithmetic Logic Unit using Verilog HDL. The ALU supports arithmetic, logical, shift, increment, decrement, and comparison operations. The project also demonstrates low-power VLSI concepts using enable-based operand isolation.

The design is simulation-ready and can be verified using Icarus Verilog and GTKWave. It can also be synthesized using FPGA tools such as Xilinx Vivado or open-source tools such as Yosys.

---

## 2. Introduction

An ALU, or Arithmetic Logic Unit, is one of the most important blocks inside a processor. It performs arithmetic and logical operations required by CPU instructions.

Common ALU operations include:

* Addition
* Subtraction
* AND
* OR
* XOR
* NOT
* Shift left
* Shift right
* Increment
* Decrement
* Compare

In modern VLSI design, power consumption is an important design challenge. A low-power ALU reduces unnecessary switching activity so that the circuit consumes less dynamic power.

---

## 3. What is an ALU?

An ALU is a combinational digital circuit used inside processors, microcontrollers, DSP processors, embedded systems, and AI accelerators.

The ALU receives input operands and a control signal called an opcode. Based on the opcode, the ALU performs the selected operation and generates the output result.

Basic ALU flow:

```text
Input Operand A
Input Operand B
Opcode Selection
        ↓
ALU Operation
        ↓
Result Generation
        ↓
Flag Generation
```

---

## 4. Need for Low-Power Design

Power consumption is a major concern in modern VLSI systems. Devices such as mobile phones, IoT sensors, smartwatches, embedded systems, and AI chips require high performance with low power consumption.

Dynamic power in CMOS circuits is mainly caused by switching activity.

Dynamic power equation:

```text
Pdynamic = α × C × V² × f
```

Where:

* α = switching activity
* C = load capacitance
* V = supply voltage
* f = operating frequency

If unnecessary switching is reduced, dynamic power can also be reduced.

---

## 5. Low-Power Technique Used

This project uses operand isolation.

Operand isolation means blocking or forcing the inputs to a fixed value when the circuit is not required to perform computation.

In this project, when the enable signal is low, the operands are forced to zero.

```verilog
assign A_iso = enable ? A : {WIDTH{1'b0}};
assign B_iso = enable ? B : {WIDTH{1'b0}};
```

When `enable = 0`, the internal ALU operands become zero. This reduces unnecessary internal switching activity.

---

## 6. Project Architecture

```text
                 +----------------------+
A -------------->|                      |
B -------------->|   Operand Isolation  |
enable --------->|                      |
                 +----------+-----------+
                            |
                            v
                 +----------------------+
opcode --------->|       ALU Core       |
                 | ADD, SUB, AND, OR    |
                 | XOR, NOT, SHIFT      |
                 | INC, DEC, CMP        |
                 +----------+-----------+
                            |
                            v
                 +----------------------+
                 |    Flag Generator    |
                 | Z, C, V, N           |
                 +----------+-----------+
                            |
                            v
                    Result and Flags
```

---

## 7. Inputs and Outputs

### Inputs

| Signal         | Width | Description                  |
| -------------- | ----: | ---------------------------- |
| A              | 8-bit | First input operand          |
| B              | 8-bit | Second input operand         |
| opcode         | 4-bit | Selects ALU operation        |
| enable         | 1-bit | Enables or disables ALU      |
| low_power_mode | 1-bit | Activates low-power behavior |

### Outputs

| Signal        | Width | Description                      |
| ------------- | ----: | -------------------------------- |
| result        | 8-bit | ALU output result                |
| zero_flag     | 1-bit | High when result is zero         |
| carry_flag    | 1-bit | High when carry/borrow occurs    |
| overflow_flag | 1-bit | High when signed overflow occurs |
| negative_flag | 1-bit | High when result MSB is 1        |

---

## 8. Opcode Table

| Opcode | Operation   | Description                    |
| ------ | ----------- | ------------------------------ |
| 0000   | ADD         | A + B                          |
| 0001   | SUB         | A - B                          |
| 0010   | AND         | A & B                          |
| 0011   | OR          | A OR B                         |
| 0100   | XOR         | A XOR B                        |
| 0101   | NOT A       | Complement of A                |
| 0110   | Shift Left  | A << 1                         |
| 0111   | Shift Right | A >> 1                         |
| 1000   | Increment A | A + 1                          |
| 1001   | Decrement A | A - 1                          |
| 1010   | Compare     | Checks whether A is equal to B |

---

## 9. Flag Explanation

### Zero Flag

The zero flag becomes high when the ALU result is zero.

Example:

```text
A = 10
B = 10
Operation = SUB
Result = 0
zero_flag = 1
```

### Carry Flag

The carry flag becomes high when an arithmetic operation generates carry.

Example:

```text
A = 255
B = 1
Operation = ADD
Result = 0
carry_flag = 1
```

### Overflow Flag

The overflow flag becomes high when signed arithmetic result exceeds the representable signed range.

Example:

```text
A = 127
B = 1
Operation = ADD
Result = -128 in signed 8-bit representation
overflow_flag = 1
```

### Negative Flag

The negative flag becomes high when the most significant bit of the result is 1.

Example:

```text
Result = 10000000
negative_flag = 1
```

---

## 10. RTL Design Explanation

The Verilog RTL design is parameterized using the `WIDTH` parameter.

```verilog
parameter WIDTH = 8
```

This allows the ALU to be modified easily for:

* 8-bit ALU
* 16-bit ALU
* 32-bit ALU

The main logic is implemented using a `case` statement based on the opcode.

Example:

```verilog
case (opcode)
    4'b0000: result = A + B;
    4'b0001: result = A - B;
    4'b0010: result = A & B;
endcase
```

The design also includes operand isolation using the enable signal.

---

## 11. Testbench Explanation

The testbench verifies the ALU by applying different values of A, B, opcode, enable, and low_power_mode.

The testbench checks:

* ALU disabled condition
* ADD operation
* SUB operation
* AND operation
* OR operation
* XOR operation
* NOT operation
* Shift left
* Shift right
* Increment
* Decrement
* Compare equal
* Compare not equal
* Zero flag
* Carry flag
* Overflow flag
* Low-power mode

The testbench also generates a VCD file for waveform analysis.

```verilog
$dumpfile("waveforms/low_power_alu.vcd");
$dumpvars(0, tb_low_power_alu);
```

---

## 12. Tools Used

| Tool           | Purpose                                 |
| -------------- | --------------------------------------- |
| Verilog HDL    | RTL design                              |
| VS Code        | Code editor                             |
| Icarus Verilog | Compilation and simulation              |
| GTKWave        | Waveform analysis                       |
| Vivado         | FPGA synthesis and implementation       |
| GitHub         | Project documentation and proof of work |

---

## 13. Simulation Commands

The following commands are used to compile, simulate, and open the waveform.

```bash
mkdir simulation
mkdir waveforms

iverilog -o simulation/alu_sim rtl/low_power_alu.v tb/tb_low_power_alu.v

vvp simulation/alu_sim

gtkwave waveforms/low_power_alu.vcd
```

---

## 14. Simulation Result

The simulation successfully verifies all ALU operations.

Expected behavior:

| Operation   | Expected Output          |
| ----------- | ------------------------ |
| ADD         | Result = A + B           |
| SUB         | Result = A - B           |
| AND         | Bitwise AND result       |
| OR          | Bitwise OR result        |
| XOR         | Bitwise XOR result       |
| NOT         | Complement of A          |
| Shift Left  | A shifted left by 1 bit  |
| Shift Right | A shifted right by 1 bit |
| Increment   | A + 1                    |
| Decrement   | A - 1                    |
| Compare     | Result = 1 if A == B     |

---

## 15. Waveform Analysis

The waveform was generated using GTKWave.

Signals observed in waveform:

* A[7:0]
* B[7:0]
* opcode[3:0]
* enable
* low_power_mode
* result[7:0]
* zero_flag
* carry_flag
* overflow_flag
* negative_flag

The waveform confirms that when `enable = 1`, the ALU performs the selected operation based on the opcode.

When `enable = 0` and `low_power_mode = 1`, the result becomes zero. This shows the effect of operand isolation and low-power behavior.

---

## 16. Low-Power Analysis

The low-power behavior is demonstrated using enable-based operand isolation.

When the ALU is disabled:

```text
enable = 0
A_iso = 0
B_iso = 0
result = 0
```

This prevents unnecessary switching inside the ALU logic.

This is a beginner-level low-power RTL technique. In real industry-level ASIC design, actual power analysis requires:

* Gate-level netlist
* SAIF file
* Switching activity report
* Power analysis tools
* Physical design data
* Clock gating cells

---

## 17. FPGA Implementation Approach

This design can be implemented on an FPGA board such as Basys 3.

Possible FPGA mapping:

| FPGA Input/Output | ALU Signal     |
| ----------------- | -------------- |
| Switches          | A input        |
| Switches          | B input        |
| Switches          | Opcode         |
| Switch            | Enable         |
| Switch            | Low-power mode |
| LEDs              | Result         |
| LEDs              | Flags          |

FPGA implementation steps:

1. Open Vivado.
2. Create a new RTL project.
3. Add `low_power_alu.v`.
4. Add constraint file.
5. Run synthesis.
6. Check utilization report.
7. Check timing report.
8. Check power report.
9. Run implementation.
10. Generate bitstream.
11. Program FPGA board.

If FPGA hardware is unavailable, simulation waveform and synthesis reports can be used as proof of work.

---

## 18. Synthesis Report Discussion

The design can be synthesized using Vivado or Yosys.

Expected synthesis resources:

* LUTs for logic operations
* LUTs and carry logic for arithmetic operations
* I/O pins for operands, opcode, enable, result, and flags
* No flip-flops expected because the design is mostly combinational

The synthesis report proves that the design is hardware implementable.

---

## 19. Applications

Low-power ALU design concepts are used in:

* CPUs
* Microcontrollers
* DSP processors
* Embedded processors
* IoT chips
* Mobile processors
* AI accelerators
* FPGA-based computing systems

---

## 20. Learning Outcomes

From this project, the following concepts were learned:

* ALU architecture
* Verilog RTL design
* Opcode-based operation selection
* Arithmetic and logical operations
* Flag generation
* Operand isolation
* Low-power VLSI concept
* Testbench writing
* Simulation using Icarus Verilog
* Waveform analysis using GTKWave
* FPGA implementation flow
* GitHub documentation

---

## 21. Limitations

This project demonstrates conceptual low-power design at RTL level.

Limitations:

* Real clock gating cells are not used
* Gate-level power analysis is not performed
* SAIF-based power estimation is not included
* FPGA hardware testing is optional
* The design is mostly combinational

---

## 22. Future Improvements

This project can be improved by adding:

* Multiplication operation
* Division operation
* Signed/unsigned mode selection
* Pipelined ALU design
* Sequential ALU with clock and reset
* Real clock gating cells
* SAIF-based power analysis
* FPGA board implementation
* UVM-based verification
* 16-bit and 32-bit synthesis comparison

---

## 23. Conclusion

This project successfully implements a parameterized Low-Power ALU using Verilog. The ALU supports arithmetic, logical, shift, increment, decrement, and compare operations.

The design includes important processor flags such as zero, carry, overflow, and negative flag. Operand isolation is used to demonstrate a low-power RTL design concept.

The project was verified using Icarus Verilog and GTKWave waveform analysis. It is also suitable for FPGA synthesis and implementation. This project demonstrates important VLSI and digital design concepts and can be used as a strong GitHub proof-of-work project.

---

## 24. Author

Swijay Singh

Project Title: Low-Power ALU Design using Verilog

Domain: VLSI Design, RTL Design, Digital Design, FPGA
