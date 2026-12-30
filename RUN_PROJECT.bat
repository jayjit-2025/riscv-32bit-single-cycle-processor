@echo off
setlocal

echo ============================================================================
echo   32-bit Single-Cycle RISC-V Processor - VHDL Simulation (GHDL)
echo ============================================================================
echo.

REM 1. Navigate to the project directory (where this batch file resides)
cd /d "%~dp0"
if errorlevel 1 (
    echo [ERROR] Failed to navigate to the project directory.
    echo.
    pause
    exit /b 1
)
echo [OK] Project directory: %CD%
echo.

REM 2. Check whether GHDL is installed and accessible
where ghdl >nul 2>nul
if errorlevel 1 (
    echo [ERROR] GHDL is not installed or not found in your system PATH.
    echo         Please install GHDL and add it to PATH, then try again.
    echo.
    pause
    exit /b 1
)
echo [OK] GHDL found.
echo.

REM Ensure output folder exists for the VCD waveform
if not exist "REPORT\output_screenshots" (
    mkdir "REPORT\output_screenshots"
    if errorlevel 1 (
        echo [ERROR] Failed to create REPORT\output_screenshots directory.
        echo.
        pause
        exit /b 1
    )
)

REM 3. Compile all existing VHDL files in dependency order (VHDL-2008)
echo [STEP 1/3] Compiling VHDL source files and testbench (--std=08)...

echo   - VHDL\alu.vhdl
ghdl -a --std=08 VHDL\alu.vhdl
if errorlevel 1 goto :compile_error

echo   - VHDL\register_file.vhdl
ghdl -a --std=08 VHDL\register_file.vhdl
if errorlevel 1 goto :compile_error

echo   - VHDL\control_unit.vhdl
ghdl -a --std=08 VHDL\control_unit.vhdl
if errorlevel 1 goto :compile_error

echo   - VHDL\instruction_memory.vhdl
ghdl -a --std=08 VHDL\instruction_memory.vhdl
if errorlevel 1 goto :compile_error

echo   - VHDL\data_memory.vhdl
ghdl -a --std=08 VHDL\data_memory.vhdl
if errorlevel 1 goto :compile_error

echo   - VHDL\program_counter.vhdl
ghdl -a --std=08 VHDL\program_counter.vhdl
if errorlevel 1 goto :compile_error

echo   - VHDL\immediate_generator.vhdl
ghdl -a --std=08 VHDL\immediate_generator.vhdl
if errorlevel 1 goto :compile_error

echo   - VHDL\riscv_processor.vhdl
ghdl -a --std=08 VHDL\riscv_processor.vhdl
if errorlevel 1 goto :compile_error

echo   - TESTBENCH\alu_testbench.vhdl
ghdl -a --std=08 TESTBENCH\alu_testbench.vhdl
if errorlevel 1 goto :compile_error

echo   - TESTBENCH\control_unit_testbench.vhdl
ghdl -a --std=08 TESTBENCH\control_unit_testbench.vhdl
if errorlevel 1 goto :compile_error

echo   - TESTBENCH\register_file_testbench.vhdl
ghdl -a --std=08 TESTBENCH\register_file_testbench.vhdl
if errorlevel 1 goto :compile_error

echo   - TESTBENCH\data_memory_testbench.vhdl
ghdl -a --std=08 TESTBENCH\data_memory_testbench.vhdl
if errorlevel 1 goto :compile_error

echo   - TESTBENCH\program_counter_testbench.vhdl
ghdl -a --std=08 TESTBENCH\program_counter_testbench.vhdl
if errorlevel 1 goto :compile_error

echo   - TESTBENCH\immediate_generator_testbench.vhdl
ghdl -a --std=08 TESTBENCH\immediate_generator_testbench.vhdl
if errorlevel 1 goto :compile_error

echo   - TESTBENCH\instruction_memory_testbench.vhdl
ghdl -a --std=08 TESTBENCH\instruction_memory_testbench.vhdl
if errorlevel 1 goto :compile_error

echo   - TESTBENCH\riscv_testbench.vhdl
ghdl -a --std=08 TESTBENCH\riscv_testbench.vhdl
if errorlevel 1 goto :compile_error

echo [OK] All VHDL files compiled successfully.
echo.

REM 4. Elaborate and run standalone unit testbenches
echo [STEP 2/3] Running standalone unit testbenches...
for %%T in (alu_tb control_unit_tb register_file_tb data_memory_tb program_counter_tb immediate_generator_tb instruction_memory_tb) do (
    ghdl -e --std=08 %%T
    if errorlevel 1 (
        echo [ERROR] Elaboration of %%T failed.
        echo.
        pause
        exit /b 1
    )
    ghdl -r --std=08 %%T --assert-level=error
    if errorlevel 1 (
        echo [ERROR] Unit test %%T failed.
        echo.
        pause
        exit /b 1
    )
)
echo [OK] All standalone unit testbenches passed.
echo.

REM Elaborate the existing processor testbench
echo   - Elaborating riscv_testbench...
ghdl -e --std=08 riscv_testbench
if errorlevel 1 (
    echo [ERROR] Elaboration of riscv_testbench failed.
    echo.
    pause
    exit /b 1
)
echo [OK] Elaboration completed successfully.
echo.

REM 5. Run the simulation and generate the VCD waveform file
echo [STEP 3/3] Running simulation (stop time: 200ns)...
ghdl -r --std=08 riscv_testbench --stop-time=200ns --vcd=REPORT\output_screenshots\riscv_processor.vcd
if errorlevel 1 (
    echo [ERROR] Simulation failed.
    echo.
    pause
    exit /b 1
)
echo [OK] Simulation completed successfully.
echo.

echo ============================================================================
echo   SUCCESS: Waveform generated at:
echo   %CD%\REPORT\output_screenshots\riscv_processor.vcd
echo ============================================================================
echo.
pause
exit /b 0

:compile_error
echo [ERROR] VHDL compilation failed. Check the messages above for details.
echo.
pause
exit /b 1
