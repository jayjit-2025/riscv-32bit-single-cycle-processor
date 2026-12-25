# Simulation Guide (GHDL & GTKWave)

## Prerequisites
- **GHDL** (compiled with VHDL-2008 support)
- **GTKWave** (for inspecting `.vcd` waveform files)

## Quick Commands

### Windows
- Run full processor simulation: `RUN_PROJECT.bat`
- Run ALU unit testbench: `run_alu_test.bat`

### Linux / macOS / WSL (via `Makefile`)
```bash
make sim     # Compile and simulate riscv_testbench
make alu     # Compile and simulate alu_tb
make wave    # Open riscv_processor.vcd in GTKWave
make clean   # Remove build artifacts and VCD files
```
