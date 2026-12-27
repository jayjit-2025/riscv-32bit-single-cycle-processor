# Testbench & Verification Guide

This repository uses **GHDL** (`--std=08`) for VHDL simulation and **GTKWave** for waveform inspection.

## Existing Testbenches

| Testbench | Top Entity | Purpose |
| :--- | :--- | :--- |
| `TESTBENCH/alu_testbench.vhdl` | `alu_tb` | Self-checking assertions for `ADD`, `SUB`, and `Zero` flag |
| `TESTBENCH/riscv_testbench.vhdl` | `riscv_testbench` | Top-level simulation driving clock, reset, and debug outputs |

## Running Tests

- **Windows:** `RUN_PROJECT.bat` (processor) or `run_alu_test.bat` (ALU)
- **Make:** `make sim`, `make alu`, `make wave`, `make clean`
- **CI:** `.github/workflows/vhdl-ci.yml` runs both testbenches on every push and PR to `main`.
