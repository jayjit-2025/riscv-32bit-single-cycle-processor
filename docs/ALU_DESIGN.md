# ALU Design & Expansion Plan

This document describes the 32-bit Arithmetic Logic Unit in `VHDL/alu.vhdl` and the planned expansion from the current 2-bit selector to a 4-bit selector.

## Current Operations (2-bit `ALU_Sel`)

| `ALU_Sel` | Operation | Description | Used By |
| :---: | :---: | :--- | :--- |
| `00` | `ADD` | `UNSIGNED(A) + UNSIGNED(B)` | `ADD`, `LW`, `SW` |
| `01` | `SUB` | `UNSIGNED(A) - UNSIGNED(B)` | `BEQ` |
| `10` | `AND` | `A and B` | Planned (`AND`, `ANDI`) |
| `11` | `OR` | `A or B` | Planned (`OR`, `ORI`) |

## Planned Expansion (4-bit `ALU_Sel`)

Once `control_unit.vhdl` decodes `funct3` and `funct7`, `ALU_Sel` will be widened to 4 bits to support `XOR`, `SLT`, `SLL`, and `SRL`.
