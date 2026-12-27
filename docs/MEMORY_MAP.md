# Memory Map

Both memories in this project are word-indexed using `address(7 downto 2)` (64 words × 32 bits = 256 bytes addressable).

## Instruction Memory (`VHDL/instruction_memory.vhdl`)

| Byte Address | Word Index `address(7 downto 2)` | Machine Code | Instruction |
| :---: | :---: | :---: | :--- |
| `0x00` | `000000` | `0x002081B3` | `ADD x3, x1, x2` |
| `0x04` | `000001` | `0x00302023` | `SW x3, 0(x0)` |
| `0x08` | `000010` | `0x00002203` | `LW x4, 0(x0)` |
| `0x0C` | `000011` | `0x00418463` | `BEQ x3, x4, +8` |
| `0x10` | `000100` | `0x001082B3` | `ADD x5, x1, x1` (skipped) |
| `0x14` | `000101` | `0x00208333` | `ADD x6, x1, x2` |
| Others | — | `0x00000000` | Default / NOP |

## Data Memory (`VHDL/data_memory.vhdl`)
- Capacity: 64 × 32-bit words (`memory_array (0 to 63)`).
- Reads: combinational when `mem_read = '1'`.
- Writes: synchronous on rising `clk` when `mem_write = '1'`.
