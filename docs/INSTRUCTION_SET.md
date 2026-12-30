# RISC-V Instruction Set Reference (Implemented)

| Instruction | Format | Opcode | `funct3` | `funct7` | Operation |
| :---: | :---: | :---: | :---: | :---: | :--- |
| `ADD` | R-type | `0110011` | `000` | `0000000` | `rd = rs1 + rs2` |
| `SUB` | R-type | `0110011` | `000` | `0100000` | `rd = rs1 - rs2` |
| `AND` | R-type | `0110011` | `111` | `0000000` | `rd = rs1 & rs2` |
| `OR` | R-type | `0110011` | `110` | `0000000` | `rd = rs1 \| rs2` |
| `XOR` | R-type | `0110011` | `100` | `0000000` | `rd = rs1 ^ rs2` |
| `SLT` | R-type | `0110011` | `010` | `0000000` | `rd = (rs1 < rs2) ? 1 : 0` (signed) |
| `SLTU` | R-type | `0110011` | `011` | `0000000` | `rd = (rs1 < rs2) ? 1 : 0` (unsigned) |
| `SLL` | R-type | `0110011` | `001` | `0000000` | `rd = rs1 << rs2[4:0]` |
| `SRL` | R-type | `0110011` | `101` | `0000000` | `rd = rs1 >> rs2[4:0]` (logical) |
| `SRA` | R-type | `0110011` | `101` | `0100000` | `rd = rs1 >> rs2[4:0]` (arithmetic) |
| `ADDI` | I-type | `0010011` | `000` | — | `rd = rs1 + imm` |
| `SLTI` | I-type | `0010011` | `010` | — | `rd = (rs1 < imm) ? 1 : 0` (signed) |
| `SLTIU` | I-type | `0010011` | `011` | — | `rd = (rs1 < imm) ? 1 : 0` (unsigned) |
| `SLLI` | I-type | `0010011` | `001` | `0000000` | `rd = rs1 << shamt` |
| `SRLI` | I-type | `0010011` | `101` | `0000000` | `rd = rs1 >> shamt` (logical) |
| `SRAI` | I-type | `0010011` | `101` | `0100000` | `rd = rs1 >> shamt` (arithmetic) |
| `ANDI` | I-type | `0010011` | `111` | — | `rd = rs1 & imm` |
| `ORI` | I-type | `0010011` | `110` | — | `rd = rs1 \| imm` |
| `XORI` | I-type | `0010011` | `100` | — | `rd = rs1 ^ imm` |
| `LW` | I-type | `0000011` | `010` | — | `rd = MEM[rs1 + imm]` |
| `SW` | S-type | `0100011` | `010` | — | `MEM[rs1 + imm] = rs2` |
| `BEQ` | B-type | `1100011` | `000` | — | `if (rs1 == rs2) PC += imm` |
| `BNE` | B-type | `1100011` | `001` | — | `if (rs1 != rs2) PC += imm` |
| `BLT` | B-type | `1100011` | `100` | — | `if (rs1 < rs2) PC += imm` (signed) |
| `BGE` | B-type | `1100011` | `101` | — | `if (rs1 >= rs2) PC += imm` (signed) |
| `BLTU` | B-type | `1100011` | `110` | — | `if (rs1 < rs2) PC += imm` (unsigned) |
| `BGEU` | B-type | `1100011` | `111` | — | `if (rs1 >= rs2) PC += imm` (unsigned) |
| `JAL` | J-type | `1101111` | — | — | `rd = PC + 4; PC += imm` |
| `JALR` | I-type | `1100111` | `000` | — | `rd = PC + 4; PC = (rs1 + imm) & ~1` |
| `LUI` | U-type | `0110111` | — | — | `rd = imm[31:12] << 12` |
| `AUIPC` | U-type | `0010111` | — | — | `rd = PC + (imm[31:12] << 12)` |
