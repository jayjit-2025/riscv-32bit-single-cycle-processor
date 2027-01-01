# RV32I Instruction Bit-Field Formats

All instructions in this 32-bit processor follow the standard RV32I fixed 32-bit encoding formats decoded by `VHDL/control_unit.vhdl` and `VHDL/immediate_generator.vhdl`.

| Format | Bit Layout (`31` → `0`) | Example Instructions |
| :---: | :--- | :--- |
| **R-type** | `funct7[31:25] \| rs2[24:20] \| rs1[19:15] \| funct3[14:12] \| rd[11:7] \| opcode[6:0]` | `ADD`, `SUB`, `AND`, `OR`, `XOR`, `SLT`, `SLTU`, `SLL`, `SRL`, `SRA` |
| **I-type** | `imm[11:0][31:20] \| rs1[19:15] \| funct3[14:12] \| rd[11:7] \| opcode[6:0]` | `ADDI`, `SLTI`, `SLTIU`, `SLLI`, `SRLI`, `SRAI`, `ANDI`, `ORI`, `XORI`, `LW`, `JALR` |
| **S-type** | `imm[11:5][31:25] \| rs2[24:20] \| rs1[19:15] \| funct3[14:12] \| imm[4:0][11:7] \| opcode[6:0]` | `SW` |
| **B-type** | `imm[12\|10:5][31:25] \| rs2[24:20] \| rs1[19:15] \| funct3[14:12] \| imm[4:1\|11][11:7] \| opcode[6:0]` | `BEQ`, `BNE`, `BLT`, `BGE`, `BLTU`, `BGEU` |
| **U-type** | `imm[31:12][31:12] \| rd[11:7] \| opcode[6:0]` | `LUI`, `AUIPC` |
| **J-type** | `imm[20\|10:1\|11\|19:12][31:12] \| rd[11:7] \| opcode[6:0]` | `JAL` |
