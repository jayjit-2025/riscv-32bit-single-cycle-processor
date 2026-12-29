# Changelog

## Unreleased
- Completed December 30 milestone: added `BNE`, `BLT`, `JAL`, `JALR`, `LUI`, and `AUIPC` decoding and datapath support.
- Extracted `VHDL/immediate_generator.vhdl` and added `immediate_generator_tb` and `instruction_memory_tb` unit testbenches.
- Updated `RUN_PROJECT.bat`, `Makefile`, and `.github/workflows/vhdl-ci.yml` to compile and run all 7 standalone unit testbenches.
- Added `docs/PIPELINE_DESIGN.md` and updated `docs/INSTRUCTION_SET.md`.
- Added standalone unit testbenches: `control_unit_tb`, `register_file_tb`, `data_memory_tb`, `program_counter_tb`.
- Added R-type decoding (`ADD`, `SUB`, `AND`, `OR`, `XOR`, `SLT`, `SLL`, `SRL`) and I-type decoding (`ADDI`, `ANDI`, `ORI`, `XORI`).
- Expanded `VHDL/alu.vhdl` with a 4-bit `ALU_Sel` covering arithmetic, logical, comparison, and shift operations.
- Added `docs/` technical reference guides, `Makefile`, `RUN_PROJECT.bat`, `run_alu_test.bat`, MIT `LICENSE`, and GitHub Actions CI.
