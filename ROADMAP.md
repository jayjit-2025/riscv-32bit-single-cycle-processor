# 45-Commit Engineering Roadmap (15 Days × 3 Commits/Day)

Each item below is a genuine, incremental improvement to the 32-bit single-cycle RISC-V processor. Every scheduled run implements the next unchecked (`[ ]`) item, verifies it with GHDL (`--std=08`), marks it `[x]`, commits with a Conventional Commit message, and pushes to `origin main`.

## Day 1 — ALU Logical Operations (Dec 26)
- [ ] **01.** `docs: document ALU expansion plan and opcode mapping in docs/ALU_DESIGN.md`
- [ ] **02.** `feat(alu): add AND and OR bitwise operations to VHDL/alu.vhdl`
- [ ] **03.** `feat(alu): add XOR bitwise operation to VHDL/alu.vhdl`

## Day 2 — ALU Shifts & Tests (Dec 27)
- [ ] **04.** `feat(alu): add SLT (set less than) signed comparison to VHDL/alu.vhdl`
- [ ] **05.** `feat(alu): add SLL and SRL shift operations to VHDL/alu.vhdl`
- [ ] **06.** `test(alu): expand TESTBENCH/alu_testbench.vhdl to verify all new ALU operations`

## Day 3 — Control Unit Decoding (Dec 28)
- [ ] **07.** `feat(control): add funct3 input port to VHDL/control_unit.vhdl`
- [ ] **08.** `feat(control): add funct7 input port to VHDL/control_unit.vhdl`
- [ ] **09.** `feat(control): widen alu_sel to 4 bits for R-type and I-type decoding`

## Day 4 — R-Type Integration (Dec 29)
- [ ] **10.** `feat(cpu): wire funct3 and funct7 signals in VHDL/riscv_processor.vhdl`
- [ ] **11.** `test(cpu): add SUB, AND, OR R-type instructions to instruction_memory.vhdl`
- [ ] **12.** `docs: update README.md supported R-type instructions`

## Day 5 — I-Type Arithmetic (Dec 30)
- [ ] **13.** `feat(control): decode ADDI opcode (0010011) in VHDL/control_unit.vhdl`
- [ ] **14.** `feat(cpu): add I-type immediate handling for ADDI in VHDL/riscv_processor.vhdl`
- [ ] **15.** `test(cpu): verify ADDI execution via GHDL simulation`

## Day 6 — I-Type Logical (Dec 31)
- [ ] **16.** `feat(control): decode ANDI and ORI via funct3 in VHDL/control_unit.vhdl`
- [ ] **17.** `feat(control): decode XORI via funct3 in VHDL/control_unit.vhdl`
- [ ] **18.** `test(cpu): add and verify ANDI/ORI/XORI test cases`

## Day 7 — Additional Branch Instructions (Jan 1)
- [ ] **19.** `feat(cpu): add BNE branch condition logic`
- [ ] **20.** `feat(cpu): add BLT signed branch comparison logic`
- [ ] **21.** `test(cpu): verify taken and not-taken BEQ/BNE/BLT branches`

## Day 8 — Unconditional Jump JAL (Jan 2)
- [ ] **22.** `feat(control): decode JAL opcode (1101111) in VHDL/control_unit.vhdl`
- [ ] **23.** `feat(cpu): add J-type immediate generator and PC+4 write-back mux`
- [ ] **24.** `test(cpu): verify JAL jump target and link register x1/rd update`

## Day 9 — Register Jump JALR (Jan 3)
- [ ] **25.** `feat(control): decode JALR opcode (1100111) in VHDL/control_unit.vhdl`
- [ ] **26.** `feat(cpu): add JALR target address calculation (rs1 + imm with LSB cleared)`
- [ ] **27.** `test(cpu): verify JALR jump-and-return sequence`

## Day 10 — Upper Immediates (Jan 4)
- [ ] **28.** `feat(cpu): add LUI (0110111) U-type immediate support`
- [ ] **29.** `feat(cpu): add AUIPC (0010111) PC-relative upper immediate support`
- [ ] **30.** `test(cpu): verify LUI and AUIPC instruction execution`

## Day 11 — Self-Checking Testbenches (Jan 5)
- [ ] **31.** `test(cpu): add self-checking assertions to TESTBENCH/riscv_testbench.vhdl`
- [ ] **32.** `test(control): add standalone TESTBENCH/control_unit_testbench.vhdl`
- [ ] **33.** `test(regfile): add standalone TESTBENCH/register_file_testbench.vhdl`

## Day 12 — Immediate Generator Refactor (Jan 6)
- [ ] **34.** `refactor(imm): extract VHDL/immediate_generator.vhdl from riscv_processor.vhdl`
- [ ] **35.** `refactor(cpu): instantiate immediate_generator in VHDL/riscv_processor.vhdl`
- [ ] **36.** `test(imm): add standalone TESTBENCH/immediate_generator_testbench.vhdl`

## Day 13 — Memory & PC Unit Tests + CI (Jan 7)
- [ ] **37.** `test(mem): add standalone TESTBENCH/data_memory_testbench.vhdl`
- [ ] **38.** `test(pc): add standalone TESTBENCH/program_counter_testbench.vhdl`
- [ ] **39.** `ci: update Makefile and .github/workflows/vhdl-ci.yml to run all testbenches`

## Day 14 — Technical Documentation (Jan 8)
- [ ] **40.** `docs: add docs/INSTRUCTION_SET.md reference table`
- [ ] **41.** `docs: add docs/ARCHITECTURE.md datapath walkthrough`
- [ ] **42.** `docs: add docs/TESTBENCH_GUIDE.md verification guide`

## Day 15 — Final Polish & Release Summary (Jan 9)
- [ ] **43.** `docs: update README.md with complete implemented instruction set`
- [ ] **44.** `build: update RUN_PROJECT.bat to run the full verification suite`
- [ ] **45.** `docs: add CHANGELOG.md summarizing all 45 improvements`
