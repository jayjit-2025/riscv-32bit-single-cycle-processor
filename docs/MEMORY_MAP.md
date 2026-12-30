# Memory Map

Both memories in this project are word-indexed using `address(7 downto 2)` (64 words × 32 bits = 256 bytes addressable).

## Instruction Memory (`VHDL/instruction_memory.vhdl`)

| Byte Address | Word Index | Machine Code | Instruction |
| :---: | :---: | :---: | :--- |
| `0x00` | `000000` | `0x002081B3` | `ADD x3, x1, x2` |
| `0x04` | `000001` | `0x00302023` | `SW x3, 0(x0)` |
| `0x08` | `000010` | `0x00002203` | `LW x4, 0(x0)` |
| `0x0C` | `000011` | `0x00418463` | `BEQ x3, x4, +8` (taken → `0x14`) |
| `0x10` | `000100` | `0x001082B3` | `ADD x5, x1, x1` (skipped) |
| `0x14` | `000101` | `0x00208333` | `ADD x6, x1, x2` |
| `0x18` | `000110` | `0x401103B3` | `SUB x7, x2, x1` |
| `0x1C` | `000111` | `0x00117433` | `AND x8, x2, x1` |
| `0x20` | `001000` | `0x001164B3` | `OR x9, x2, x1` |
| `0x24` | `001001` | `0x00508513` | `ADDI x10, x1, 5` |
| `0x28` | `001010` | `0x00F0F593` | `ANDI x11, x1, 15` |
| `0x2C` | `001011` | `0x0050E613` | `ORI x12, x1, 5` |
| `0x30` | `001100` | `0x00F0C693` | `XORI x13, x1, 15` |
| `0x34` | `001101` | `0x00209463` | `BNE x1, x2, +8` (taken → `0x3C`) |
| `0x38` | `001110` | `0x00108733` | `ADD x14, x1, x1` (skipped) |
| `0x3C` | `001111` | `0x00109463` | `BNE x1, x1, +8` (not taken → `0x40`) |
| `0x40` | `010000` | `0x0020C463` | `BLT x1, x2, +8` (taken → `0x48`) |
| `0x44` | `010001` | `0x001087B3` | `ADD x15, x1, x1` (skipped) |
| `0x48` | `010010` | `0x00114463` | `BLT x2, x1, +8` (not taken → `0x4C`) |
| `0x4C` | `010011` | `0x0080086F` | `JAL x16, +8` (jump → `0x54`, link `x16 = 0x50`) |
| `0x50` | `010100` | `0x001088B3` | `ADD x17, x1, x1` (skipped) |
| `0x54` | `010101` | `0x00C80967` | `JALR x18, x16, 12` (jump → `0x5C`, link `x18 = 0x58`) |
| `0x58` | `010110` | `0x001089B3` | `ADD x19, x1, x1` (skipped) |
| `0x5C` | `010111` | `0x12345A37` | `LUI x20, 0x12345` |
| `0x60` | `011000` | `0x00001A97` | `AUIPC x21, 0x00001` |
| Others | — | `0x00000000` | Default / NOP |

## Data Memory (`VHDL/data_memory.vhdl`)
- Capacity: 64 × 32-bit words (`memory_array (0 to 63)`).
- Reads: combinational when `mem_read = '1'`.
- Writes: synchronous on rising `clk` when `mem_write = '1'`.
