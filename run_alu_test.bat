@echo off
setlocal

echo ============================================================================
echo   32-bit Single-Cycle RISC-V Processor - ALU Unit Test (GHDL)
echo ============================================================================
echo.

cd /d "%~dp0"
if errorlevel 1 (
    echo [ERROR] Failed to navigate to the project directory.
    echo.
    pause
    exit /b 1
)
echo [OK] Project directory: %CD%
echo.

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

if not exist "REPORT\output_screenshots" (
    mkdir "REPORT\output_screenshots"
    if errorlevel 1 (
        echo [ERROR] Failed to create REPORT\output_screenshots directory.
        echo.
        pause
        exit /b 1
    )
)

echo [STEP 1/3] Compiling ALU module and testbench (--std=08)...
echo   - VHDL\alu.vhdl
ghdl -a --std=08 VHDL\alu.vhdl
if errorlevel 1 goto :compile_error

echo   - TESTBENCH\alu_testbench.vhdl
ghdl -a --std=08 TESTBENCH\alu_testbench.vhdl
if errorlevel 1 goto :compile_error

echo [OK] ALU files compiled successfully.
echo.

echo [STEP 2/3] Elaborating testbench (alu_tb)...
ghdl -e --std=08 alu_tb
if errorlevel 1 (
    echo [ERROR] Elaboration of alu_tb failed.
    echo.
    pause
    exit /b 1
)
echo [OK] Elaboration completed successfully.
echo.

echo [STEP 3/3] Running ALU testbench...
ghdl -r --std=08 alu_tb --vcd=REPORT\output_screenshots\alu.vcd
if errorlevel 1 (
    echo [ERROR] ALU simulation failed.
    echo.
    pause
    exit /b 1
)
echo [OK] ALU simulation completed successfully.
echo.

echo ============================================================================
echo   SUCCESS: ALU waveform generated at:
echo   %CD%\REPORT\output_screenshots\alu.vcd
echo ============================================================================
echo.
pause
exit /b 0

:compile_error
echo [ERROR] VHDL compilation failed. Check the messages above for details.
echo.
pause
exit /b 1
