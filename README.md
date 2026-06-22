# Low-Power ALU Design using Verilog

## Overview

This project implements a **Low-Power Arithmetic Logic Unit (ALU)** using Verilog HDL. The ALU is designed to perform arithmetic, logical, shift, increment, decrement, and comparison operations.

The project also demonstrates a beginner-friendly low-power VLSI technique called **operand isolation**. When the ALU is disabled, internal operands are forced to zero to reduce unnecessary switching activity.

This project is suitable for:

* VLSI course project
* Digital design project
* Verilog RTL practice
* FPGA-based learning
* GitHub proof of work
* Placement portfolio

---

## Project Objective

The objective of this project is to design and verify a parameterized Low-Power ALU using Verilog.

The ALU supports:

* Arithmetic operations
* Logical operations
* Shift operations
* Compare operation
* Flag generation
* Enable-based control
* Operand isolation
* Low-power mode

---

## What is an ALU?

An **ALU**, or **Arithmetic Logic Unit**, is one of the most important blocks inside a processor. It performs arithmetic and logical operations required by CPU instructions.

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

---

## Why Low-Power ALU?

In modern VLSI design, power consumption is a major design challenge. Devices such as mobile phones, IoT systems, embedded systems, and AI accelerators need high performance with low power consumption.

Dynamic power in digital circuits depends on switching activity.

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

## Low-Power Technique Used

This project uses **operand isolation**.

When the ALU is disabled using the `enable` signal, the internal operands are forced to zero.

```verilog
assign A_iso = enable ? A : {WIDTH{1'b0}};
assign B_iso = enable ? B : {WIDTH{1'b0}};
```

When:

```text
enable = 0
```

Then:

```text
A_iso = 0
B_iso = 0
result = 0
```

This reduces unnecessary switching activity inside the ALU logic.

---

## Features

* Parameterized Verilog ALU design
* Default 8-bit ALU
* Can be extended to 16-bit or 32-bit
* Arithmetic operations
* Logical operations
* Shift operations
* Compare operation
* Zero flag
* Carry flag
* Overflow flag
* Negative flag
* Operand isolation
* Low-power mode
* Testbench-based verification
* GTKWave waveform analysis
* FPGA implementation approach
* GitHub-ready documentation

---

## ALU Operations

| Opcode | Operation   | Description                    |
| ------ | ----------- | ------------------------------ |
| `0000` | ADD         | A + B                          |
| `0001` | SUB         | A - B                          |
| `0010` | AND         | A & B                          |
| `0011` | OR          | A OR B                         |
| `0100` | XOR         | A XOR B                        |
| `0101` | NOT A       | Complement of A                |
| `0110` | Shift Left  | A << 1                         |
| `0111` | Shift Right | A >> 1                         |
| `1000` | Increment A | A + 1                          |
| `1001` | Decrement A | A - 1                          |
| `1010` | Compare     | Checks whether A is equal to B |

---

## Flag Description

| Flag            | Meaning                                  |
| --------------- | ---------------------------------------- |
| `zero_flag`     | Becomes high when result is zero         |
| `carry_flag`    | Becomes high when carry or borrow occurs |
| `overflow_flag` | Becomes high when signed overflow occurs |
| `negative_flag` | Shows the MSB of the result              |

---

## Project Architecture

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

## Folder Structure

```text
Low-Power-ALU-Verilog/
│
├── constraints/
│   └── alu_basys3.xdc
│
├── docs/
│   └── project_report.md
│
├── images/
│   ├── projectStructure.png
│   ├── rtl_code.png
│   ├── testbench_code.png
│   └── waveform_gtkwave.png
│
├── reports/
│   └── synthesis_report_notes.md
│
├── rtl/
│   └── low_power_alu.v
│
├── simulation/
│   ├── alu_sim
│   └── simulation_commands.txt
│
├── tb/
│   └── tb_low_power_alu.v
│
├── waveforms/
│   └── low_power_alu.vcd
│
├── .gitignore
└── README.md
```

---

## File Description

| File/Folder                          | Description                      |
| ------------------------------------ | -------------------------------- |
| `rtl/low_power_alu.v`                | Main Verilog RTL design          |
| `tb/tb_low_power_alu.v`              | Testbench for ALU verification   |
| `constraints/alu_basys3.xdc`         | FPGA constraint file example     |
| `simulation/simulation_commands.txt` | Commands used for simulation     |
| `waveforms/low_power_alu.vcd`        | Generated waveform file          |
| `reports/synthesis_report_notes.md`  | Synthesis and power report notes |
| `docs/project_report.md`             | Complete project report          |
| `images/`                            | Project screenshots              |
| `.gitignore`                         | Git ignore file                  |
| `README.md`                          | Project documentation            |

---

## Tools Used

| Tool           | Purpose                                 |
| -------------- | --------------------------------------- |
| Verilog HDL    | RTL design                              |
| VS Code        | Code editor                             |
| Icarus Verilog | Compilation and simulation              |
| GTKWave        | Waveform analysis                       |
| Vivado         | FPGA synthesis and implementation       |
| GitHub         | Project documentation and proof of work |

---

## How to Run the Project

### Step 1: Clone the Repository

```bash
git clone https://github.com/Swijay/Low-Power-ALU-Verilog.git
cd Low-Power-ALU-Verilog
```

### Step 2: Create Required Folders

```bash
mkdir simulation
mkdir waveforms
```

### Step 3: Compile Verilog Files

```bash
iverilog -o simulation/alu_sim rtl/low_power_alu.v tb/tb_low_power_alu.v
```

### Step 4: Run Simulation

```bash
vvp simulation/alu_sim
```

### Step 5: Open Waveform

```bash
gtkwave waveforms/low_power_alu.vcd
```

---

## Simulation Verification

The testbench verifies:

* ALU disabled condition
* ADD operation
* SUB operation
* AND operation
* OR operation
* XOR operation
* NOT operation
* Shift left operation
* Shift right operation
* Increment operation
* Decrement operation
* Compare operation
* Zero flag
* Carry flag
* Overflow flag
* Negative flag
* Low-power mode behavior

---

## Expected Simulation Behavior

| Test Case       | Expected Behavior                  |
| --------------- | ---------------------------------- |
| `enable = 0`    | ALU output becomes zero            |
| `opcode = 0000` | ADD operation is performed         |
| `opcode = 0001` | SUB operation is performed         |
| `opcode = 0010` | AND operation is performed         |
| `opcode = 0011` | OR operation is performed          |
| `opcode = 0100` | XOR operation is performed         |
| `opcode = 0101` | NOT A operation is performed       |
| `opcode = 0110` | Shift left operation is performed  |
| `opcode = 0111` | Shift right operation is performed |
| `opcode = 1000` | Increment operation is performed   |
| `opcode = 1001` | Decrement operation is performed   |
| `opcode = 1010` | Compare operation is performed     |

---

## Screenshots

This section contains proof-of-work screenshots for the Low-Power ALU Design using Verilog project.

### 1. Project Folder Structure

This screenshot shows the complete project folder structure, including RTL code, testbench, simulation files, waveform file, documentation, reports, and README.

![Project Structure](images/projectStructure.png)

---

### 2. RTL Code

This screenshot shows the main Verilog RTL design file of the Low-Power ALU. It includes opcode-based operation selection, operand isolation, result generation, and flag generation.

![RTL Code](images/rtl_code.png)

---

### 3. Testbench Code

This screenshot shows the Verilog testbench used to verify ALU operations, low-power mode, and flag behavior.

![Testbench Code](images/testbench_code.png)

---

### 4. GTKWave Waveform Output

This screenshot shows the simulation waveform generated using GTKWave. It verifies input operands, opcode selection, enable signal, low-power mode, ALU result, and flags.

![GTKWave Waveform](images/waveform_gtkwave.png)

---

## Waveform Analysis

The GTKWave waveform verifies the working of the Low-Power ALU.

Observed signals:

* `A[7:0]`
* `B[7:0]`
* `opcode[3:0]`
* `enable`
* `low_power_mode`
* `result[7:0]`
* `zero_flag`
* `carry_flag`
* `overflow_flag`
* `negative_flag`

When `enable = 1`, the ALU performs operations according to the selected opcode.

When `enable = 0` and `low_power_mode = 1`, the result becomes zero. This demonstrates the low-power behavior using operand isolation.

---

## FPGA Implementation Approach

This design can be implemented on an FPGA board such as Basys 3.

Possible FPGA mapping:

| FPGA Component | ALU Signal     |
| -------------- | -------------- |
| Switches       | A input        |
| Switches       | B input        |
| Switches       | Opcode         |
| Switch         | Enable         |
| Switch         | Low-power mode |
| LEDs           | Result         |
| LEDs           | Flags          |

### Vivado Steps

1. Open Vivado.
2. Create a new RTL project.
3. Add `rtl/low_power_alu.v`.
4. Add `constraints/alu_basys3.xdc`.
5. Run synthesis.
6. Check utilization report.
7. Check timing report.
8. Check power report.
9. Run implementation.
10. Generate bitstream.
11. Program FPGA board.

If FPGA hardware is not available, simulation output, waveform file, and screenshots can be used as proof of work.

---

## Synthesis Report Discussion

The design can be synthesized using Vivado or Yosys.

Expected hardware resources:

* LUTs for logic operations
* Carry logic for arithmetic operations
* I/O pins for operands, opcode, enable, result, and flags
* Few or no flip-flops because the design is mostly combinational

The synthesis report helps prove that the Verilog design is hardware implementable.

---

## Low-Power Design Discussion

This project demonstrates a beginner-level low-power RTL design concept.

The operand isolation logic prevents unnecessary internal switching when ALU operation is not required.

However, real industry-level power analysis requires:

* Gate-level netlist
* SAIF file
* Switching activity report
* ASIC power analysis tools
* Physical design data
* Clock gating cells

---

## Applications

Low-power ALU concepts are used in:

* CPUs
* Microcontrollers
* DSP processors
* Embedded systems
* IoT chips
* Mobile processors
* AI accelerators
* FPGA-based systems

---

## Learning Outcomes

Through this project, I learned:

* ALU architecture
* Verilog RTL design
* Opcode-based operation selection
* Arithmetic and logical operations
* Flag generation
* Operand isolation
* Low-power VLSI design concept
* Testbench writing
* Icarus Verilog simulation
* GTKWave waveform analysis
* FPGA implementation flow
* GitHub documentation

---

## Future Improvements

Possible future improvements:

* Add multiplication operation
* Add division operation
* Add signed/unsigned mode
* Add pipelined ALU
* Add sequential ALU with clock and reset
* Add real clock gating cells
* Add SAIF-based power analysis
* Add FPGA board demo
* Add UVM-based verification
* Compare 8-bit, 16-bit, and 32-bit ALU synthesis results

---

## Project Status

Completed:

* RTL design
* Testbench
* Simulation
* Waveform generation
* Low-power concept demonstration
* Documentation
* GitHub-ready folder structure

---

## Author

**Swijay Singh**

Domain: VLSI Design, RTL Design, Digital Design, FPGA

---

## License

This project is open-source and available under the MIT License.
