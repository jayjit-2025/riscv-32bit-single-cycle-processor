# Register File Map

`VHDL/register_file.vhdl` implements 32 × 32-bit registers (`x0`–`x31`) with two combinational read ports and one synchronous write port.

## Special Initialization in This Project

On `reset = '1'`, all registers clear to `0x00000000` except:

| Register | Initial Value | Decimal | Purpose in Test Program |
| :---: | :---: | :---: | :--- |
| `x0` | `0x00000000` | `0` | Hardwired zero (writes ignored) |
| `x1` | `0x0000000A` | `10` | Seed operand for `ADD` tests |
| `x2` | `0x00000014` | `20` | Seed operand for `ADD` tests |

All other registers (`x3`–`x31`) start at `0` and are updated on rising clock edges when `reg_write = '1'`.
