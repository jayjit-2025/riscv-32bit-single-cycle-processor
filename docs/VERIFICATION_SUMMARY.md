# Verification Summary (GHDL `--std=08`)

All 8 VHDL design entities and 8 testbenches compile, elaborate, and pass assertions via `RUN_PROJECT.bat`, `Makefile` (`make test-all`), and GitHub Actions CI (`.github/workflows/vhdl-ci.yml`).

| Testbench | Top Entity | Sim End Time | Result |
| :--- | :--- | :---: | :--- |
| `TESTBENCH/alu_testbench.vhdl` | `alu_tb` | `110 ns` | Passed (11 assertions: `ADD`, `SUB`, `Zero`, `AND`, `OR`, `XOR`, `SLT`, `SLL`, `SRL`, `SRA`, `SLTU`) |
| `TESTBENCH/control_unit_testbench.vhdl` | `control_unit_tb` | `220 ns` | Passed (R-type, I-type, `LW`, `SW`, all 6 branches, `JAL`, `JALR`, `LUI`, `AUIPC`) |
| `TESTBENCH/register_file_testbench.vhdl` | `register_file_tb` | `45 ns` | Passed (reset values, `x0` hardwired zero, read/write) |
| `TESTBENCH/data_memory_testbench.vhdl` | `data_memory_tb` | `20 ns` | Passed (write, read, `mem_read = '0'` gating) |
| `TESTBENCH/program_counter_testbench.vhdl` | `program_counter_tb` | `25 ns` | Passed (reset, sequential, branch jump update) |
| `TESTBENCH/immediate_generator_testbench.vhdl` | `immediate_generator_tb` | `60 ns` | Passed (I/S/B/J/U-type sign extension) |
| `TESTBENCH/instruction_memory_testbench.vhdl` | `instruction_memory_tb` | `110 ns` | Passed (all program checkpoints + default NOP) |
| `TESTBENCH/riscv_testbench.vhdl` | `riscv_testbench` | `200 ns` | Passed (self-checking PC, ALU, control, branch & jump assertions) |
