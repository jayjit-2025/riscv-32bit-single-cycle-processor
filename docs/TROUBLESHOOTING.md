# Troubleshooting (GHDL & GTKWave)

- **`ghdl` not recognized:** Ensure GHDL's `bin/` directory is added to your system `PATH` and reopen your terminal.
- **Stale library warnings (`-Wlibrary`):** Delete `work-obj08.cf` and recompile from scratch.
- **Simulation runs forever:** Pass `--stop-time=200ns` when running `riscv_testbench` because its clock generator runs indefinitely.
- **No signals visible in GTKWave:** Select `riscv_testbench` in the **SST** pane, select the debug signals, and click **Append** (or **Insert**).
