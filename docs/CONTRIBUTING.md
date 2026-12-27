# Contributing Guidelines

Contributions that keep this educational 32-bit single-cycle RISC-V processor clean, modular, and easy to follow are welcome.

## Workflow
1. Fork or branch from `main`.
2. Keep changes focused and use Conventional Commit messages (`feat:`, `fix:`, `docs:`, `test:`, `refactor:`, `ci:`).
3. Verify all VHDL files compile and pass with GHDL (`--std=08`):
   ```bash
   make alu
   make sim
   ```
4. Open a pull request describing what changed and how it was tested.
