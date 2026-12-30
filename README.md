# Design and Simulation of a 32-bit Single-Cycle RISC-V Processor in VHDL

![VHDL](https://img.shields.io/badge/Language-VHDL--2008-blue?style=flat-square)
![RISC-V](https://img.shields.io/badge/ISA-RISC--V%20(Subset)-orange?style=flat-square)
![GHDL](https://img.shields.io/badge/Simulator-GHDL-green?style=flat-square)
![GTKWave](https://img.shields.io/badge/Waveform-GTKWave-purple?style=flat-square)
![Academic Project](https://img.shields.io/badge/Type-Academic%20Project%20(CS391)-lightgrey?style=flat-square)
![VHDL CI](https://github.com/jayjit-2025/riscv-32bit-single-cycle-processor/actions/workflows/vhdl-ci.yml/badge.svg)
![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=flat-square)

A hardware design and simulation project implementing a simplified 32-bit single-cycle RISC-V processor using VHDL, demonstrating instruction execution, arithmetic operations, memory access, and conditional branching.

---

## Student Information

| Field | Details |
| :--- | :--- |
| **Name** | Jayjit Dutta |
| **Section** | 2C |
| **Group** | Y |
| **Student ID** | NIT/2025/1450 |
| **Roll No.** | 127250600156 |
| **Registration No.** | 251270110213 |
| **Stream** | Computer Science and Engineering (CSE) |
| **Course Name** | Computer Architecture |
| **Course Code** | CS391 |

---

## Table of Contents

- [Abstract](#abstract)
- [Introduction](#introduction)
- [Project Objectives](#project-objectives)
- [Tools and Technologies](#tools-and-technologies)
- [Repository Structure](#repository-structure)
- [Processor Architecture and Components](#processor-architecture-and-components)
- [System Architecture Diagram](#system-architecture-diagram)
- [Supported Instructions](#supported-instructions)
- [Input and Output](#input-and-output)
- [Working Principle](#working-principle)
- [Instruction Execution Example](#instruction-execution-example)
- [Flowchart](#flowchart)
- [Simulation Methodology](#simulation-methodology)
- [Simulation Results & GTKWave Analysis](#simulation-results--gtkwave-analysis)
- [Results and Discussion](#results-and-discussion)
- [Conclusion](#conclusion)
- [Future Scope](#future-scope)
- [Bibliography](#bibliography)

---

## Abstract

RISC-V is an open-standard Reduced Instruction Set Computer (RISC) instruction set architecture (ISA) widely used in academia and industry for teaching and designing modern processors. A **single-cycle processor** executes every instruction completely within a single clock cycle, making it an ideal model for understanding the fundamentals of datapath organization and control logic. This project presents the design and simulation of a simplified **32-bit single-cycle RISC-V processor** written in **VHDL** (IEEE Standard 1076-2008). The processor implements core datapath and control components—including a Program Counter, Instruction Memory, Control Unit, Register File, Immediate Generator, Arithmetic Logic Unit (ALU), Data Memory, write-back logic, and branch address logic—to support a focused subset of four instructions: `ADD`, `SW`, `LW`, and `BEQ`. The design is compiled and simulated using **GHDL**, and internal debug signals are exported to Value Change Dump (`.vcd`) files for inspection in **GTKWave**. Simulation waveforms verify instruction fetch, register addition, memory store and load control sequencing, and conditional branching over a preloaded six-instruction test program.

---

## Introduction

Understanding how a central processing unit (CPU) fetches, decodes, and executes instructions is central to Computer Architecture. This project builds a simplified, educational CPU from scratch in hardware description code so each signal and component can be observed directly.

1. **What is RISC-V?**
   RISC-V (pronounced "risk-five") is a free, open-source instruction set architecture based on RISC design principles. Unlike proprietary ISAs, anyone can study, implement, and extend RISC-V for learning, research, or commercial hardware.
2. **What is meant by a 32-bit processor?**
   A 32-bit processor uses 32-bit-wide registers, 32-bit arithmetic operations, 32-bit memory addresses, and 32-bit instructions. In this design, every data path bus and register holds a 32-bit `STD_LOGIC_VECTOR(31 downto 0)`.
3. **What is a single-cycle processor?**
   In a single-cycle architecture, each instruction completes its fetch, decode, register read, execution, memory access, write-back, and next-PC update within **one clock cycle**. While real high-performance CPUs use pipelining to improve throughput, the single-cycle model clearly exposes how all hardware blocks cooperate.
4. **Why are we implementing this architecture?**
   Implementing a minimal subset of RISC-V reinforces theoretical concepts from CS391—such as opcodes, register files, ALU flags, immediate sign extension, and branch target calculation—through hands-on hardware description and waveform analysis.
5. **What is VHDL?**
   **VHDL** (*VHSIC Hardware Description Language*) is a strongly typed language used to model, simulate, and synthesize digital electronic systems. Rather than writing sequential software instructions for an existing CPU, VHDL describes concurrent hardware blocks and the wires connecting them.
6. **What is the purpose of simulation?**
   Simulation lets designers test digital hardware on a computer before manufacturing or deploying it to an FPGA. By applying a clock, reset, and test program in a testbench, we can inspect every signal over time to verify that the processor behaves as intended.

> **Scope Note:** This project implements a selected subset of four RISC-V instructions (`ADD`, `SW`, `LW`, `BEQ`) for academic demonstration. It is not a complete RV32I implementation or a commercial-grade processor.

---

## Project Objectives

- Understand the fundamental datapath and control architecture of a 32-bit CPU.
- Trace the complete instruction execution cycle from fetch to program counter update.
- Implement a simplified single-cycle RISC-V processor using modular VHDL entities.
- Understand how individual components interact via control signals and data buses.
- Demonstrate 32-bit arithmetic addition (`ADD`).
- Demonstrate data memory write (`SW`) and read (`LW`) operations.
- Demonstrate conditional branching (`BEQ`) using ALU subtraction and zero detection.
- Verify individual and integrated processor behavior through GHDL simulation.
- Observe and interpret internal processor signals using GTKWave waveforms.

---

## Tools and Technologies

| Tool | Purpose |
| :--- | :--- |
| **VHDL** | Hardware description language (compiled with `--std=08`) used to describe all processor modules and testbenches. |
| **GHDL** | Open-source VHDL compiler and simulator used to analyze, elaborate, and run simulations and generate `.vcd` waveform files. |
| **GTKWave** | Waveform viewer used to load `.vcd` dumps and visually inspect clock, reset, PC, instruction, ALU, and control signals over time. |
| **Visual Studio Code** | Source-code editor used for writing, organizing, and maintaining VHDL modules, testbenches, and documentation. |

**Workflow:** Source files in `VHDL/` and `TESTBENCH/` are written in VS Code, compiled and simulated sequentially with GHDL to produce a `.vcd` trace file, and opened in GTKWave to verify signal transitions cycle by cycle.

---

## Repository Structure

```text
RISC_V_Processor/
│
├── VHDL/
│   ├── program_counter.vhdl      # 32-bit PC register with async reset
│   ├── instruction_memory.vhdl   # Read-only memory with preloaded test program
│   ├── control_unit.vhdl         # Full opcode/funct3/funct7 decoder
│   ├── register_file.vhdl        # 32 x 32-bit register file (x0 hardwired to 0)
│   ├── immediate_generator.vhdl  # I/S/B/J/U-type immediate sign extender
│   ├── alu.vhdl                  # 32-bit ALU (10 ops, Zero/LT/LTU flags)
│   ├── data_memory.vhdl          # 64 x 32-bit word-addressed data memory
│   └── riscv_processor.vhdl      # Top-level structural integration
│
├── TESTBENCH/
│   ├── alu_testbench.vhdl
│   ├── control_unit_testbench.vhdl
│   ├── register_file_testbench.vhdl
│   ├── data_memory_testbench.vhdl
│   ├── program_counter_testbench.vhdl
│   ├── immediate_generator_testbench.vhdl
│   ├── instruction_memory_testbench.vhdl
│   └── riscv_testbench.vhdl
│
├── REPORT/
│   └── output_screenshots/
│       ├── riscv_processor_waveform.png.jpeg   # Full GTKWave waveform (0–200 ns)
│       ├── riscv_active_execution_zoom.png     # Zoomed active execution (0–85 ns)
│       └── riscv_branch_jump_detail.png        # Zoomed memory & branch jump (20–80 ns)
│
├── .github/
│   └── workflows/
│       └── vhdl-ci.yml              # GitHub Actions CI for GHDL simulation
├── .gitattributes                   # Consistent LF/CRLF line-ending rules
├── .gitignore
├── LICENSE                          # MIT License
├── Makefile                         # Cross-platform build/simulation targets
├── README.md
├── RUN_PROJECT.bat                  # Windows batch script for processor simulation
└── run_alu_test.bat                 # Windows batch script for ALU unit test
```

---

## Processor Architecture and Components

All modules below correspond directly to the VHDL source files in `VHDL/`.

### 1. Program Counter (`VHDL/program_counter.vhdl`)
- **Purpose:** Holds the 32-bit byte address of the current instruction and updates it on each rising clock edge.
- **Inputs:** `clk`, `reset`, `next_pc (31 downto 0)`.
- **Outputs:** `pc (31 downto 0)`.
- **Interaction:** On `reset = '1'`, `pc_reg` is asynchronously cleared to `0x00000000`. On each rising edge of `clk`, `pc_reg` latches `next_pc` from the top-level branch/PC+4 multiplexer. Its output `pc` drives `instruction_memory` and feeds the PC+4 and branch target adders.

### 2. Instruction Memory (`VHDL/instruction_memory.vhdl`)
- **Purpose:** Combinational read-only memory storing the 32-bit RISC-V machine code instructions to execute.
- **Inputs:** `address (31 downto 0)` (word-indexed using `address(7 downto 2)`).
- **Outputs:** `instruction (31 downto 0)`.
- **Interaction:** Receives `pc_current` from the Program Counter and immediately outputs the corresponding 32-bit instruction word. Unmapped addresses return `0x00000000`.

### 3. Control Unit (`VHDL/control_unit.vhdl`)
- **Purpose:** Decodes the 7-bit RISC-V opcode field and asserts the control signals required by the datapath for that instruction.
- **Inputs:** `opcode (6 downto 0)` — wired to `instruction(6 downto 0)`.
- **Outputs:** `reg_write`, `mem_read`, `mem_write`, `mem_to_reg`, `alu_src`, `branch`, `alu_sel (1 downto 0)`.
- **Interaction:** Drives control lines across the Register File, ALU input multiplexer, ALU operation selector, Data Memory, write-back multiplexer, and branch decision logic.

<details>
<summary><strong>Control Signal Truth Table (Click to expand)</strong></summary>

| Instruction | Opcode | `reg_write` | `mem_read` | `mem_write` | `mem_to_reg` | `alu_src` | `branch` | `alu_sel` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `ADD` | `0110011` | `1` | `0` | `0` | `0` | `0` | `0` | `00` (ADD) |
| `LW` | `0000011` | `1` | `1` | `0` | `1` | `1` | `0` | `00` (ADD) |
| `SW` | `0100011` | `0` | `0` | `1` | `0` | `1` | `0` | `00` (ADD) |
| `BEQ` | `1100011` | `0` | `0` | `0` | `0` | `0` | `1` | `01` (SUB) |
| Others | default | `0` | `0` | `0` | `0` | `0` | `0` | `00` (ADD) |

</details>

### 4. Register File (`VHDL/register_file.vhdl`)
- **Purpose:** Implements 32 general-purpose 32-bit registers (`x0`–`x31`) supporting two combinational reads and one synchronous write.
- **Inputs:** `clk`, `reset`, `read_reg1 (4 downto 0)`, `read_reg2 (4 downto 0)`, `write_reg (4 downto 0)`, `write_data (31 downto 0)`, `reg_write`.
- **Outputs:** `read_data1 (31 downto 0)`, `read_data2 (31 downto 0)`.
- **Interaction:** Reads source registers `rs1` (`instruction(19 downto 15)`) and `rs2` (`instruction(24 downto 20)`). Register `x0` is hardwired to `0x00000000` on both reads and protected against writes. On `reset = '1'`, all registers are cleared except `x1` (initialized to `0x0000000A` = 10) and `x2` (initialized to `0x00000014` = 20) to seed the test program. On the rising clock edge, when `reg_write = '1'` and `write_reg /= "00000"`, `write_back_data` is written into `rd` (`instruction(11 downto 7)`).

### 5. Immediate Generator (inside `VHDL/riscv_processor.vhdl`)
- **Purpose:** Extracts and sign-extends immediate constants from the 32-bit instruction into a 32-bit signed value.
- **Inputs:** `instruction (31 downto 0)` (specifically `instruction(6 downto 0)` and the format-specific immediate bit slices).
- **Outputs:** `immediate (31 downto 0)`.
- **Interaction:** Implemented as a combinational `process` inside the top-level `riscv_processor`. Supports:
  - **I-type (`LW`, opcode `0000011`):** `instruction(31 downto 20)` sign-extended to 32 bits.
  - **S-type (`SW`, opcode `0100011`):** `instruction(31 downto 25) & instruction(11 downto 7)` sign-extended to 32 bits.
  - **B-type (`BEQ`, opcode `1100011`):** `instruction(31) & instruction(7) & instruction(30 downto 25) & instruction(11 downto 8) & '0'` sign-extended to 32 bits.
  - **Default:** `0x00000000`.

### 6. Arithmetic Logic Unit — ALU (`VHDL/alu.vhdl`)
- **Purpose:** Performs 32-bit arithmetic operations and computes the `Zero` equality flag.
- **Inputs:** `A (31 downto 0)`, `B (31 downto 0)`, `ALU_Sel (1 downto 0)`.
- **Outputs:** `Result (31 downto 0)`, `Zero`.
- **Interaction:** `A` receives `read_data1`. `B` receives either `read_data2` (`alu_src = '0'`) or `immediate` (`alu_src = '1'`). When `ALU_Sel = "00"`, it computes unsigned addition `A + B` (used for `ADD` and `LW`/`SW` address calculation). When `ALU_Sel = "01"`, it computes unsigned subtraction `A - B` (used for `BEQ` comparison). If `Result = 0`, `Zero` is asserted to `'1'`.

### 7. Data Memory (`VHDL/data_memory.vhdl`)
- **Purpose:** Implements a 64-word × 32-bit data memory (word-indexed via `address(7 downto 2)`) for storing and loading data.
- **Inputs:** `clk`, `mem_read`, `mem_write`, `address (31 downto 0)`, `write_data (31 downto 0)`.
- **Outputs:** `read_data (31 downto 0)`.
- **Interaction:** Receives the computed memory address from `alu_result` and write data from `read_data2`. Writes occur synchronously on the rising clock edge when `mem_write = '1'`. Reads are combinational when `mem_read = '1'`; otherwise `read_data` outputs `0x00000000`.

### 8. Write-Back & Branch / Next-PC Logic (inside `VHDL/riscv_processor.vhdl`)
- **Write-Back Multiplexer:** Selects `memory_data` when `mem_to_reg = '1'` (`LW`), otherwise selects `alu_result` (`ADD`). Output `write_back_data` connects back to the Register File's `write_data` port.
- **Branch & Next-PC Logic:** Computes `pc_plus4 = pc_current + 4` and `branch_target = pc_current + signed(immediate)`. Sets `pc_next = branch_target` when `branch = '1' and zero_flag = '1'`; otherwise `pc_next = pc_plus4`. Feeds `pc_next` back to the Program Counter.

---

## System Architecture Diagram

```mermaid
flowchart LR
    PC["Program Counter\n(program_counter.vhdl)"]
    IM["Instruction Memory\n(instruction_memory.vhdl)"]
    CU["Control Unit\n(control_unit.vhdl)"]
    RF["Register File\n(register_file.vhdl)"]
    IMM["Immediate Generator\n(in riscv_processor.vhdl)"]
    ALUMUX["MUX\n(alu_src)"]
    ALU["ALU\n(alu.vhdl)"]
    DM["Data Memory\n(data_memory.vhdl)"]
    WBMUX["Write-Back MUX\n(mem_to_reg)"]
    PCADD["PC + 4"]
    BRADD["PC + Immediate"]
    BRGATE["Branch Gate\n(branch AND zero_flag)"]
    PCMUX["Next PC MUX"]

    PC -->|"pc_current"| IM
    PC -->|"pc_current"| PCADD
    PC -->|"pc_current"| BRADD

    IM -->|"instruction[6:0]"| CU
    IM -->|"rs1, rs2, rd"| RF
    IM -->|"instruction"| IMM

    CU -.->|"reg_write"| RF
    CU -.->|"alu_src"| ALUMUX
    CU -.->|"alu_sel"| ALU
    CU -.->|"mem_read, mem_write"| DM
    CU -.->|"mem_to_reg"| WBMUX
    CU -.->|"branch"| BRGATE

    RF -->|"read_data1"| ALU
    RF -->|"read_data2"| ALUMUX
    RF -->|"read_data2 (write_data)"| DM
    IMM -->|"immediate"| ALUMUX
    IMM -->|"immediate"| BRADD

    ALUMUX -->|"alu_input2"| ALU
    ALU -->|"alu_result (address)"| DM
    ALU -->|"alu_result"| WBMUX
    ALU -.->|"zero_flag"| BRGATE

    DM -->|"memory_data"| WBMUX
    WBMUX -->|"write_back_data"| RF

    PCADD -->|"pc_plus4"| PCMUX
    BRADD -->|"branch_target"| PCMUX
    BRGATE -.->|"branch_taken"| PCMUX
    PCMUX -->|"pc_next"| PC
```

---

## Supported Instructions

This project implements a focused four-instruction subset of the RV32I base integer instruction set:

| Instruction | Type | Machine Code (in Test Program) | Description | Purpose |
| :--- | :---: | :---: | :--- | :--- |
| **`ADD`** | R-type | `0x002081B3`, `0x001082B3`, `0x00208333` | Adds two source registers and stores the result in a destination register. | Arithmetic operation |
| **`SUB`** | R-type | `0x401103B3` | Subtracts `rs2` from `rs1` (`funct7 = 0100000`, `funct3 = 000`). | Arithmetic operation |
| **`AND`** | R-type | `0x00117433` | Bitwise AND of two registers (`funct3 = 111`). | Logical operation |
| **`OR`** | R-type | `0x001164B3` | Bitwise OR of two registers (`funct3 = 110`). | Logical operation |
| **`SW`** | S-type | `0x00302023` | Stores a 32-bit word from a source register into data memory. | Memory write |
| **`LW`** | I-type | `0x00002203` | Loads a 32-bit word from data memory into a destination register. | Memory read |
| **`BEQ`** | B-type | `0x00418463` | Compares two registers by subtraction; branches by signed offset if equal. | Conditional branching |

### Simple Examples

- **`ADD x3, x1, x2`**: Computes `x3 ← x1 + x2`. With `x1 = 10` (`0x0A`) and `x2 = 20` (`0x14`), `x3` becomes `30` (`0x1E`).
- **`SW x3, 0(x0)`**: Computes effective address `x0 + 0 = 0x00` and writes the 32-bit value of `x3` (`30`) into Data Memory word `0`.
- **`LW x4, 0(x0)`**: Computes effective address `x0 + 0 = 0x00`, reads word `0` (`30`) from Data Memory, and writes it into `x4`.
- **`BEQ x3, x4, +8`**: Subtracts `x3 - x4`. Since both equal `30`, the ALU sets `Zero = '1'`, and `pc_next` jumps from `0x0C` to `0x0C + 8 = 0x14`, skipping the instruction at `0x10`.

> **Note:** Instruction decoding in `control_unit.vhdl` inspects only the 7-bit `opcode` field (it does not additionally check `funct3`/`funct7`), which is sufficient for this four-instruction academic subset.

---

## Input and Output

Based directly on the top-level entity `riscv_processor` in [riscv_processor.vhdl](VHDL/riscv_processor.vhdl):

### Primary Inputs
| Port | Width | Description |
| :--- | :---: | :--- |
| `clk` | 1-bit | Master clock signal (10 ns period in `riscv_testbench.vhdl`, toggling every 5 ns). |
| `reset` | 1-bit | Asynchronous active-high reset initializing PC to `0`, `x1 = 10`, `x2 = 20`, and all other registers to `0`. |

Internal data inputs supplied during execution include the fetched 32-bit instruction from `instruction_memory`, register operands (`read_data1`, `read_data2`), sign-extended immediates (`immediate`), and read data from `data_memory` (`memory_data`).

### Observable Debug Outputs
| Port | Width | Description |
| :--- | :---: | :--- |
| `debug_pc` | 32-bit | Current Program Counter address (`pc_current`). |
| `debug_instruction` | 32-bit | Current 32-bit instruction word fetched from Instruction Memory. |
| `debug_alu_result` | 32-bit | Output of the ALU (`alu_result`) for arithmetic or effective address calculation. |
| `debug_reg_write` | 1-bit | Asserted (`'1'`) when the current instruction writes back to the Register File (`ADD`, `LW`). |
| `debug_mem_write` | 1-bit | Asserted (`'1'`) when the current instruction writes to Data Memory (`SW`). |
| `debug_zero` | 1-bit | Asserted (`'1'`) when `alu_result = 0x00000000` (used with `branch` for `BEQ`). |

---

## Working Principle

Every instruction executes within a single clock cycle through the following sequence:

1. **Reset:** Asserting `reset = '1'` resets `pc_reg` to `0x00000000` and initializes the Register File (`x0 = 0`, `x1 = 10`, `x2 = 20`, all other registers `0`).
2. **Instruction Fetch:** `pc_current` addresses `instruction_memory`, which combinationally outputs the 32-bit instruction word.
3. **Instruction Decode:** The Control Unit reads `instruction(6 downto 0)` (`opcode`) and sets all control signals (`reg_write`, `mem_read`, `mem_write`, `mem_to_reg`, `alu_src`, `branch`, `alu_sel`).
4. **Operand Read & Immediate Generation:** The Register File reads `rs1` and `rs2` combinationally, while the Immediate Generator extracts and sign-extends the instruction's immediate value if applicable.
5. **ALU Execution:** The ALU receives `read_data1` and either `read_data2` or `immediate`, performs addition (`"00"`) or subtraction (`"01"`), and updates `alu_result` and `zero_flag`.
6. **Data Memory Access:** For `LW`, Data Memory reads the word at `alu_result` combinationally. For `SW`, Data Memory writes `read_data2` to the word at `alu_result` on the rising clock edge.
7. **Write-Back:** The write-back multiplexer selects either `memory_data` (`LW`) or `alu_result` (`ADD`) and supplies it to the Register File for writing on the rising clock edge.
8. **Branch Evaluation & Next PC:** In parallel, `pc_plus4` and `branch_target` are computed. If `branch = '1'` and `zero_flag = '1'`, `pc_next` takes `branch_target`; otherwise it takes `pc_plus4`.
9. **Clock Edge Commit:** On the next rising edge of `clk`, the Program Counter latches `pc_next` (and any pending register or memory write occurs), beginning the next instruction cycle.

---

## Instruction Execution Example

The following six-instruction program is hardcoded in [instruction_memory.vhdl](VHDL/instruction_memory.vhdl):

| Address | Machine Code | Assembly | Expected Operation |
| :---: | :---: | :--- | :--- |
| `0x00` | `0x002081B3` | `ADD x3, x1, x2` | `x3 ← 10 + 20 = 30` (`0x0000001E`) |
| `0x04` | `0x00302023` | `SW x3, 0(x0)` | Store `30` into Data Memory at address `0x00` |
| `0x08` | `0x00002203` | `LW x4, 0(x0)` | Load `30` from Data Memory address `0x00` into `x4` |
| `0x0C` | `0x00418463` | `BEQ x3, x4, +8` | Compare `x3` and `x4`; equal (`Zero = '1'`), branch to `0x14` |
| `0x10` | `0x001082B3` | `ADD x5, x1, x1` | **Skipped** because `BEQ` is taken |
| `0x14` | `0x00208333` | `ADD x6, x1, x2` | `x6 ← 10 + 20 = 30` (`0x0000001E`) |

After `0x14`, `pc_current` advances to `0x18`, `0x1C`, `0x20`, and beyond, where `instruction_memory` outputs `0x00000000` (all control signals inactive, `debug_alu_result = 0x00000000`, `debug_zero = '1'`).

---

## Flowchart

```mermaid
flowchart TD
    START([START]) --> INIT["Initialize Processor Components"]
    INIT --> RESET["Apply Reset (reset = '1')\nPC = 0x00, x1 = 10, x2 = 20"]
    RESET --> FETCH["Fetch Instruction from\nInstruction Memory at PC"]
    FETCH --> DECODE["Decode Opcode in Control Unit\n& Extract Immediate"]
    DECODE --> READ["Read Source Registers\n(rs1, rs2) from Register File"]
    READ --> TYPE{"Instruction Type?"}

    TYPE -->|ADD| EXEC_ADD["ALU: rs1 + rs2\n(alu_sel = 00, alu_src = 0)"]
    EXEC_ADD --> WB_ADD["Write ALU Result to rd\n(reg_write = 1, mem_to_reg = 0)"]
    WB_ADD --> PC4["Next PC = PC + 4"]

    TYPE -->|SW| EXEC_SW["ALU: rs1 + Imm\n(alu_sel = 00, alu_src = 1)"]
    EXEC_SW --> MEM_W["Write rs2 to Data Memory\n(mem_write = 1)"]
    MEM_W --> PC4

    TYPE -->|LW| EXEC_LW["ALU: rs1 + Imm\n(alu_sel = 00, alu_src = 1)"]
    EXEC_LW --> MEM_R["Read Word from Data Memory\n(mem_read = 1)"]
    MEM_R --> WB_LW["Write Memory Data to rd\n(reg_write = 1, mem_to_reg = 1)"]
    WB_LW --> PC4

    TYPE -->|BEQ| EXEC_BEQ["ALU: rs1 - rs2\n(alu_sel = 01, branch = 1)"]
    EXEC_BEQ --> BR_CHK{"Zero Flag = '1'?"}
    BR_CHK -->|Yes| PC_BR["Next PC = PC + Imm\n(Branch Taken)"]
    BR_CHK -->|No| PC4

    PC4 --> UPDATE["Update PC on Rising Clock Edge"]
    PC_BR --> UPDATE
    UPDATE --> STOP{"End of Test\nSimulation?"}
    STOP -->|No| FETCH
    STOP -->|Yes| END([END])
```

---

## Simulation Methodology

The simulation follows standard GHDL analysis, elaboration, and run steps using VHDL-2008 (`--std=08`):

1. **Analyze** all VHDL source modules and the target testbench with `ghdl -a`.
2. **Elaborate** the top-level testbench entity with `ghdl -e`.
3. **Run** the simulation with `ghdl -r` and export signal transitions to a `.vcd` waveform file.
4. **Visualize** the `.vcd` file in GTKWave.

### 1. ALU Unit Test (`alu_tb`)

```powershell
ghdl -a --std=08 VHDL/alu.vhdl
ghdl -a --std=08 TESTBENCH/alu_testbench.vhdl
ghdl -e --std=08 alu_tb
ghdl -r --std=08 alu_tb --vcd=REPORT/output_screenshots/alu.vcd
```

### 2. Full RISC-V Processor Simulation (`riscv_testbench`)

```powershell
ghdl -a --std=08 VHDL/alu.vhdl
ghdl -a --std=08 VHDL/register_file.vhdl
ghdl -a --std=08 VHDL/control_unit.vhdl
ghdl -a --std=08 VHDL/instruction_memory.vhdl
ghdl -a --std=08 VHDL/data_memory.vhdl
ghdl -a --std=08 VHDL/program_counter.vhdl
ghdl -a --std=08 VHDL/riscv_processor.vhdl
ghdl -a --std=08 TESTBENCH/riscv_testbench.vhdl
ghdl -e --std=08 riscv_testbench
ghdl -r --std=08 riscv_testbench --stop-time=200ns --vcd=REPORT/output_screenshots/riscv_processor.vcd
```

### 3. Open Waveform in GTKWave

```powershell
gtkwave REPORT/output_screenshots/riscv_processor.vcd
```

> **Note:** `TESTBENCH/riscv_testbench.vhdl` uses an infinite clock generator (`clk <= not clk after 5 ns;`) and asserts `reset <= '1'` for `20 ns`, followed by `reset <= '0'` and a `100 ns` wait before printing `"RISC-V Processor Simulation Completed!"`. Passing `--stop-time=200ns` stops the simulation cleanly so the trace matches the captured waveform window (`0 ns` to `200 ns`).

---

## Simulation Results & GTKWave Analysis

### Full Processor Waveform (`0 ns` – `200 ns`)

![RISC-V Processor Waveform](REPORT/output_screenshots/riscv_processor_waveform.png.jpeg)

### Cycle-by-Cycle Signal Breakdown

Observations directly visible in the GTKWave capture of `REPORT/output_screenshots/riscv_processor.vcd`:

| Time Window | `reset` | `debug_pc` | `debug_instruction` | Instruction | `debug_alu_result` | `debug_reg_write` | `debug_mem_write` | `debug_zero` |
| :---: | :---: | :---: | :---: | :--- | :---: | :---: | :---: | :---: |
| `0 – 20 ns` | `1` | `0x00000000` | `0x002081B3` | `ADD x3, x1, x2` (held in reset) | `0x0000001E` | `1` | `0` | `0` |
| `20 – 25 ns` | `0` | `0x00000000` | `0x002081B3` | `ADD x3, x1, x2` | `0x0000001E` | `1` | `0` | `0` |
| `25 – 35 ns` | `0` | `0x00000004` | `0x00302023` | `SW x3, 0(x0)` | `0x00000000` | `0` | `1` | `1` |
| `35 – 45 ns` | `0` | `0x00000008` | `0x00002203` | `LW x4, 0(x0)` | `0x00000000` | `1` | `0` | `1` |
| `45 – 55 ns` | `0` | `0x0000000C` | `0x00418463` | `BEQ x3, x4, +8` | `0x00000000` | `0` | `0` | `1` |
| `55 – 65 ns` | `0` | `0x00000014` | `0x00208333` | `ADD x6, x1, x2` (`0x10` skipped) | `0x0000001E` | `1` | `0` | `0` |
| `65 – 200 ns` | `0` | `0x00000018+` | `0x00000000` | Default / NOP | `0x00000000` | `0` | `0` | `1` |

### Key Observations from the Waveform

- **Clock & Reset:** `clk` toggles every 5 ns (10 ns period). `reset` remains high for the first 20 ns, holding `debug_pc` at `0x00000000`.
- **Arithmetic Execution (`ADD`):** At `0x00`, `debug_alu_result` equals `0x0000001E` (decimal 30), `debug_reg_write` is `'1'`, and `debug_zero` is `'0'`.
- **Memory Store (`SW`):** At `0x04`, `debug_mem_write` pulses `'1'`, `debug_reg_write` drops to `'0'`, and `debug_alu_result` equals `0x00000000` (effective address `x0 + 0`).
- **Memory Load (`LW`):** At `0x08`, `debug_reg_write` returns to `'1'`, `debug_mem_write` is `'0'`, and `debug_alu_result` equals `0x00000000` (effective address `x0 + 0`).
- **Conditional Branch (`BEQ`):** At `0x0C`, `debug_alu_result` is `0x00000000` and `debug_zero` is `'1'`. On the next rising clock edge (55 ns), `debug_pc` jumps directly from `0x0000000C` to **`0x00000014`**, skipping **`0x00000010`**, and executes `ADD x6, x1, x2` (`debug_alu_result = 0x0000001E`, `debug_reg_write = '1'`).
- **Post-Program Behavior:** From `0x18` onward, `debug_instruction` is `0x00000000` and both write-enable signals stay low.

### Zoomed-In Execution View (`0 ns` – `85 ns`)

Zoomed crop of the active execution window from the GTKWave capture above, showing the reset release at `20 ns`, all six instructions of the program window, and the transition to `0x00000000` (NOP) after `65 ns`.

![Active Execution Zoom (0-85 ns)](REPORT/output_screenshots/riscv_active_execution_zoom.png)

### Memory Access & Branch Jump Detail (`20 ns` – `80 ns`)

Focused view showing `SW` asserting `debug_mem_write` (`25–35 ns`), `LW` asserting `debug_reg_write` (`35–45 ns`), `BEQ` asserting `debug_zero` (`45–55 ns`), and `debug_pc` jumping directly from `0x0000000C` to `0x00000014` (skipping `0x00000010`).

![Branch Jump and Control Signals Detail (20-80 ns)](REPORT/output_screenshots/riscv_branch_jump_detail.png)

### Additional Screenshot Placeholders

- **ALU Unit Testbench Waveform:** `REPORT/output_screenshots/alu_waveform.png` *(placeholder — not yet captured)*

---

## Results and Discussion

- **VHDL Compilation:** All seven design modules in `VHDL/` and both testbenches in `TESTBENCH/` are structured cleanly for GHDL VHDL-2008 compilation.
- **Unit Verification (`alu_tb`):** The ALU testbench includes self-checking `assert` statements for addition (`10 + 20 = 30`), subtraction (`50 - 20 = 30`), and zero-flag detection (`10 - 10 = 0`).
- **Processor Simulation (`riscv_testbench`):** The captured GTKWave trace confirms reset behavior, sequential PC increment by 4, correct opcode-driven control pulses for `ADD`, `SW`, `LW`, and `BEQ`, ALU computation of `0x1E` (30), and a taken branch that skips address `0x10` and lands at `0x14`.

### Known Limitations & Verification Scope

It is important to distinguish between **successful waveform simulation** and **comprehensive functional verification**:

- `riscv_testbench.vhdl` currently exposes only six top-level debug signals (`debug_pc`, `debug_instruction`, `debug_alu_result`, `debug_reg_write`, `debug_mem_write`, `debug_zero`). It does not directly export internal register contents (e.g., `x3`, `x4`, `x6`) or Data Memory word values to top-level ports, nor does it include automated `assert` statements.
- Therefore, while the waveform directly confirms that the control sequence and branch jump (`0x0C → 0x14`) executed correctly (which depends on `x3 = x4`), checking the exact stored data inside `data_memory` and `register_file` requires inspecting internal hierarchy signals in GTKWave or adding testbench assertions.
- Only four instructions (`ADD`, `SW`, `LW`, `BEQ`) are implemented, decoded solely from the 7-bit `opcode`.
- `x1` and `x2` are pre-initialized on reset for demonstration purposes rather than loaded via `ADDI` instructions.

---

## Conclusion

This project successfully designs, integrates, and simulates a simplified 32-bit single-cycle RISC-V processor in VHDL using GHDL and GTKWave. By decomposing the CPU into modular components—Program Counter, Instruction Memory, Control Unit, Register File, Immediate Generator, ALU, Data Memory, and branch/write-back logic—the project demonstrates how arithmetic execution, memory access, and conditional branching work together in hardware within a single clock cycle. The waveform trace verifies the expected instruction sequence and branch jump from `0x0C` to `0x14`, strengthening practical understanding of Computer Architecture, VHDL modeling, and digital hardware simulation.

---

## Future Scope

- Implement additional RV32I instructions such as `SUB`, `AND`, `OR`, `SLT`, `ADDI`, `BNE`, `JAL`, and `JALR`.
- Decode `funct3` and `funct7` fields in `control_unit.vhdl` to distinguish R-type and I-type operations accurately.
- Add automated self-checking `assert` statements in `riscv_testbench.vhdl` and expose optional register/memory inspection ports for thorough verification.
- Expand Instruction Memory and Data Memory to run loops, array operations, and multi-function test programs.
- Extend the single-cycle architecture into a classic 5-stage pipelined RISC-V processor (IF, ID, EX, MEM, WB) with hazard detection and forwarding.

---

> **Update:** The processor has since been expanded beyond the initial 4-instruction baseline to decode and execute **31 RV32I instructions** (`ADD`, `SUB`, `AND`, `OR`, `XOR`, `SLT`, `SLTU`, `SLL`, `SRL`, `SRA`, `ADDI`, `SLTI`, `SLTIU`, `SLLI`, `SRLI`, `SRAI`, `ANDI`, `ORI`, `XORI`, `LW`, `SW`, `BEQ`, `BNE`, `BLT`, `BGE`, `BLTU`, `BGEU`, `JAL`, `JALR`, `LUI`, `AUIPC` — see [docs/INSTRUCTION_SET.md](docs/INSTRUCTION_SET.md)) with 8 self-checking GHDL testbenches.

## Additional Documentation

- [Architecture Overview](docs/ARCHITECTURE.md)
- [ALU Design & Expansion](docs/ALU_DESIGN.md)
- [4-Bit ALU Operations Reference](docs/ALU_OPERATIONS.md)
- [Control Signal Reference](docs/CONTROL_SIGNALS.md)
- [Debug Signals & GTKWave Guide](docs/DEBUG_SIGNALS.md)
- [5-Stage Pipeline Design Roadmap](docs/PIPELINE_DESIGN.md)
- [Verification Summary (8 Testbenches)](docs/VERIFICATION_SUMMARY.md)
- [Register File Map](docs/REGISTER_MAP.md)
- [Memory Map](docs/MEMORY_MAP.md)
- [Branch Logic (`BEQ`)](docs/BRANCH_LOGIC.md)
- [Single-Cycle Timing Notes](docs/TIMING_ANALYSIS.md)
- [Instruction Set Guide](docs/INSTRUCTION_GUIDE.md)
- [Simulation Guide](docs/SIMULATION_GUIDE.md)
- [Testbench Guide](docs/TESTBENCH_GUIDE.md)
- [Instruction Set Reference (Implemented)](docs/INSTRUCTION_SET.md)
- [Glossary](docs/GLOSSARY.md)
- [Troubleshooting (GHDL & GTKWave)](docs/TROUBLESHOOTING.md)
- [Changelog](CHANGELOG.md)
- [Contributing Guidelines](docs/CONTRIBUTING.md)

---

## Bibliography

1. Waterman, A., & Asanović, K. (Eds.). *The RISC-V Instruction Set Manual, Volume I: Unprivileged ISA*. RISC-V International. https://riscv.org/technical/specifications/
2. IEEE Computer Society. *IEEE Standard VHDL Language Reference Manual (IEEE Std 1076-2008)*. https://standards.ieee.org/ieee/1076/4341/
3. Gingold, T., et al. *GHDL Official Documentation*. https://ghdl.github.io/ghdl/
4. Bybell, T. *GTKWave Electronic Waveform Viewer Documentation*. https://gtkwave.sourceforge.net/
5. Patterson, D. A., & Hennessy, J. L. *Computer Organization and Design RISC-V Edition: The Hardware/Software Interface*. Morgan Kaufmann.
6. Harris, S. L., & Harris, D. *Digital Design and Computer Architecture: RISC-V Edition*. Morgan Kaufmann.
