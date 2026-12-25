# Supported RISC-V Instruction Set Reference

This project currently implements a 4-instruction subset of the RV32I base integer instruction set.

| Instruction | Format | Opcode | `funct3` | `funct7` | Operation |
| :---: | :---: | :---: | :---: | :---: | :--- |
| `ADD` | R-type | `0110011` | `000` | `0000000` | `rd = rs1 + rs2` |
| `LW` | I-type | `0000011` | `010` | — | `rd = MEM[rs1 + imm]` |
| `SW` | S-type | `0100011` | `010` | — | `MEM[rs1 + imm] = rs2` |
| `BEQ` | B-type | `1100011` | `000` | — | `if (rs1 == rs2) PC = PC + imm` |
