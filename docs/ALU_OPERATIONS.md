# 4-Bit ALU Operations Reference

Complete operation mapping for `VHDL/alu.vhdl`.

| `ALU_Sel` | Operation | Expression | Flags Updated |
| :---: | :---: | :--- | :--- |
| `0000` | `ADD` | `UNSIGNED(A) + UNSIGNED(B)` | `Zero`, `LessThan`, `LessThanU` |
| `0001` | `SUB` | `UNSIGNED(A) - UNSIGNED(B)` | `Zero`, `LessThan`, `LessThanU` |
| `0010` | `AND` | `A and B` | `Zero`, `LessThan`, `LessThanU` |
| `0011` | `OR` | `A or B` | `Zero`, `LessThan`, `LessThanU` |
| `0100` | `XOR` | `A xor B` | `Zero`, `LessThan`, `LessThanU` |
| `0101` | `SLT` | `(SIGNED(A) < SIGNED(B)) ? 1 : 0` | `Zero`, `LessThan`, `LessThanU` |
| `0110` | `SLL` | `A << B[4:0]` | `Zero`, `LessThan`, `LessThanU` |
| `0111` | `SRL` | `A >> B[4:0]` (logical) | `Zero`, `LessThan`, `LessThanU` |
| `1000` | `SRA` | `A >>> B[4:0]` (arithmetic) | `Zero`, `LessThan`, `LessThanU` |
| `1001` | `SLTU` | `(UNSIGNED(A) < UNSIGNED(B)) ? 1 : 0` | `Zero`, `LessThan`, `LessThanU` |

Additional combinational output: `XOR_Result <= A xor B`.
