# Single-Cycle Timing Notes

In a single-cycle RISC-V processor, the clock period must accommodate the slowest instruction path.

## Simulation Clock
- `TESTBENCH/riscv_testbench.vhdl` generates a **10 ns** clock period (`clk <= not clk after 5 ns;`).
- `reset` is held high for **20 ns** before instruction fetching advances.
- Simulation stops cleanly at **200 ns** (`--stop-time=200ns`).

## Longest Conceptual Path (`LW`)
`PC → Instruction Memory → Register File Read → ALU (Address) → Data Memory Read → Write-Back MUX → Register File Setup`

In behavioral RTL simulation with GHDL, combinational delays are zero-time delta cycles, so all signals settle before the next rising clock edge.
