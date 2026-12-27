# Branch Logic Walkthrough (`BEQ`)

`VHDL/riscv_processor.vhdl` implements conditional branching for `BEQ` (opcode `1100011`).

## How `BEQ` Executes
1. **Immediate Decoding:** B-type immediate is assembled as:
   `instruction(31) & instruction(7) & instruction(30 downto 25) & instruction(11 downto 8) & '0'`
   and sign-extended to 32 bits.
2. **Comparison:** `control_unit.vhdl` sets `branch = '1'` and `alu_sel = "01"` (`SUB`). The ALU computes `rs1 - rs2` and sets `zero_flag = '1'` when equal.
3. **Target Selection:**
   - `branch_target <= pc_current + signed(immediate)`
   - `pc_next <= branch_target when branch = '1' and zero_flag = '1' else pc_plus4;`

## Test Program Example (`0x0C`)
`BEQ x3, x4, +8` compares `x3 = 30` and `x4 = 30`. Since `zero_flag = '1'`, `pc_next` jumps from `0x0C` to `0x14`, skipping `0x10`.
