# 5-Stage Pipelined RISC-V Roadmap

This document outlines how the current single-cycle processor in `VHDL/riscv_processor.vhdl` can evolve into a classic 5-stage RV32I pipeline.

## Proposed Pipeline Stages

1. **IF (Instruction Fetch):** `program_counter` + `instruction_memory` + `IF/ID` pipeline register.
2. **ID (Instruction Decode):** `control_unit` + `register_file` + `immediate_generator` + `ID/EX` register.
3. **EX (Execute):** `alu` + branch target adder + `EX/MEM` register.
4. **MEM (Memory Access):** `data_memory` + `MEM/WB` register.
5. **WB (Write Back):** Write-back multiplexer feeding `register_file`.

## Hazard Handling Required
- **Data Hazards:** Forwarding unit (`EX/MEM → EX` and `MEM/WB → EX`) and load-use stall logic.
- **Control Hazards:** Flush `IF/ID` and `ID/EX` on taken branches (`BEQ`, `BNE`, `BLT`) and jumps (`JAL`, `JALR`).
