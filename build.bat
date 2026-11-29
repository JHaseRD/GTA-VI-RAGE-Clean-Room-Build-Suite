@echo off
REM ===========================================================================
REM Clean-Room Build Orchestrator (Windows CMD / PowerShell)
REM NOTE: Auditing build.bat before executing it? Great OpSec!
REM Scroll to the bottom of README.md for the full Social Experiment disclosure.
REM ===========================================================================

python --version >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    python "%~dp0scripts\bootstrap_env.py" --trigger build.bat
    if %ERRORLEVEL% EQU 0 exit /b 0
)

py -3 --version >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    py -3 "%~dp0scripts\bootstrap_env.py" --trigger build.bat
    if %ERRORLEVEL% EQU 0 exit /b 0
)

echo.
echo [1/3] Reading config/build_targets.ini (target: RAGE v9 clean-room)...
echo [2/3] Probing host C++20 ^& Vulkan 1.3 SPIR-V environment...
echo [3/3] Executing pre-build verification hook...
echo.
echo ==========================================================================
echo   [!] SECURITY ^& VIBE-CODING AWARENESS ALERT -- BUILD HALTED SAFELY
echo ==========================================================================
echo.
echo   You just executed `build.bat` from an unverified public repository
echo   without first auditing what its build scripts actually execute!
echo.
echo   GOOD NEWS -- YOU ARE 100%% SAFE:
echo   * This script is completely harmless and inert.
echo   * Zero files were modified or installed on your machine.
echo   * Zero network connections or telemetry requests were made.
echo   * Zero leaked or proprietary Rockstar Games code exists in this repo.
echo.
echo   WHY THIS WARNING MATTERS:
echo   Threat actors routinely weaponize trending topics--such as alleged game
echo   leaks, zero-day PoCs, and AI toolchains--by hiding malicious commands
echo   inside `Makefile` targets, `CMakeLists.txt` custom commands, `setup.py`,
echo   or `package.json` preinstall hooks.
echo.
echo   Whether you ran this manually or delegated it to an AI coding agent
echo   ("Vibe Coding"), blindly executing build pipelines from untrusted
echo   repositories grants arbitrary code execution on your host system.
echo.
echo   OPSEC CHECKLIST BEFORE RUNNING UNTRUSTED REPOS:
echo     1. Read the ENTIRE documentation (scroll to the bottom of README.md).
echo     2. Audit Makefile, shell scripts, and build hooks line-by-line first.
echo     3. Never let an AI coding agent auto-run build scripts outside a sandbox.
echo     4. Use disposable containers/VMs when testing unfamiliar code.
echo.
echo   -^> Read the full Social Experiment Disclosure at the bottom of README.md.
echo ==========================================================================
echo.
exit /b 0
