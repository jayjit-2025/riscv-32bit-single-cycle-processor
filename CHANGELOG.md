# Changelog

## Unreleased
- **December 31 year-end release (31 RV32I instructions, 8 self-checking testbenches):**
  - Added `BGE`, `BLTU`, `BGEU` branch support and `LessThanU` ALU flag.
  - Added `SRA` and `SLTU` ALU operations plus `SLTI`, `SLTIU`, `SLLI`, `SRLI`, and `SRAI` decoding.
  - Added end-to-end `JAL`, `JALR`, `LUI`, and `AUIPC` test program instructions and self-checking assertions in `riscv_testbench.vhdl`.
  - Updated `RUN_PROJECT.bat` and `Makefile` (`test-all`) to run all 8 testbenches automatically.
  - Updated `docs/INSTRUCTION_SET.md`, `docs/CONTROL_SIGNALS.md`, `README.md`, and completed all 45 items in `ROADMAP.md`.
- Completed December 30 milestone: added `BNE`, `BLT`, `JAL`, `JALR`, `LUI`, and `AUIPC` decoding and datapath support.
- Extracted `VHDL/immediate_generator.vhdl` and added `immediate_generator_tb` and `instruction_memory_tb` unit testbenches.
- Updated `RUN_PROJECT.bat`, `Makefile`, and `.github/workflows/vhdl-ci.yml` to compile and run all 7 standalone unit testbenches.
- Added `docs/PIPELINE_DESIGN.md` and updated `docs/INSTRUCTION_SET.md`.
- Added standalone unit testbenches: `control_unit_tb`, `register_file_tb`, `data_memory_tb`, `program_counter_tb`.
- Added R-type decoding (`ADD`, `SUB`, `AND`, `OR`, `XOR`, `SLT`, `SLL`, `SRL`) and I-type decoding (`ADDI`, `ANDI`, `ORI`, `XORI`).
- Expanded `VHDL/alu.vhdl` with a 4-bit `ALU_Sel` covering arithmetic, logical, comparison, and shift operations.
- Added `docs/` technical reference guides, `Makefile`, `RUN_PROJECT.bat`, `run_alu_test.bat`, MIT `LICENSE`, and GitHub Actions CI.
