# Processor Architecture Overview

This document summarizes the single-cycle datapath implemented in `VHDL/riscv_processor.vhdl`.

## Stages Executed Within One Clock Cycle

1. **Fetch (IF):** `program_counter.vhdl` outputs `pc_current`, addressing `instruction_memory.vhdl`.
2. **Decode (ID):** `control_unit.vhdl` decodes `instruction(6 downto 0)`; `register_file.vhdl` reads `rs1`/`rs2`; the inline immediate generator sign-extends immediates.
3. **Execute (EX):** `alu.vhdl` computes arithmetic results, effective addresses, and `zero_flag`.
4. **Memory (MEM):** `data_memory.vhdl` handles synchronous writes (`SW`) and combinational reads (`LW`).
5. **Write-Back (WB):** A 2-to-1 multiplexer selects either `memory_data` or `alu_result` for `register_file.vhdl`.
6. **PC Update:** `pc_next` selects `branch_target` when `branch = '1' and zero_flag = '1'`, otherwise `pc_current + 4`.
