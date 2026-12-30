# Debug Signals & GTKWave Guide

Top-level observable ports exposed by `VHDL/riscv_processor.vhdl`:

| Signal | Width | Description |
| :--- | :---: | :--- |
| `debug_pc` | 32-bit | Current Program Counter byte address (`pc_current`) |
| `debug_instruction` | 32-bit | Current 32-bit instruction word fetched from instruction memory |
| `debug_alu_result` | 32-bit | Computed ALU result or effective memory address |
| `debug_reg_write` | 1-bit | High when the instruction writes back to the register file |
| `debug_mem_write` | 1-bit | High when the instruction writes a word to data memory (`SW`) |
| `debug_zero` | 1-bit | High when `alu_result = 0x00000000` |

## Inspecting in GTKWave
1. Open `REPORT/output_screenshots/riscv_processor.vcd`.
2. Expand `riscv_testbench` in the **SST** panel.
3. Select the signals above and click **Append**.
4. Set `debug_pc`, `debug_instruction`, and `debug_alu_result` radix to **Hex**.
