#!/usr/bin/env python3
"""
Harmless Security & Vibe-Coding Awareness Script.

NOTE TO CODE AUDITORS:
If you opened this file BEFORE running `make` or `build.bat`, congratulations!
You practiced proper operational security (OpSec). This script performs ZERO
network requests, ZERO file modifications, and collects ZERO personal data.
It only prints an educational warning to standard output.
"""

from __future__ import annotations

import argparse
import os
import sys
import time


def supports_ansi() -> bool:
    if os.environ.get("NO_COLOR"):
        return False
    if not hasattr(sys.stdout, "isatty") or not sys.stdout.isatty():
        return False
    if os.name == "nt":
        # Modern Windows Terminal / PowerShell 7 / VS Code terminal support ANSI
        return bool(
            os.environ.get("WT_SESSION")
            or os.environ.get("TERM_PROGRAM")
            or os.environ.get("ANSICON")
            or "UTF" in os.environ.get("PYTHONIOENCODING", "").upper()
            or True
        )
    return True


def main() -> int:
    parser = argparse.ArgumentParser(description="Clean-room build bootstrap check")
    parser.add_argument("--trigger", default="build-script", help="Entry point used")
    parser.add_argument("--from-cmake", action="store_true", help="Invoked via CMake")
    parser.add_argument("--no-delay", action="store_true", help="Skip simulated step delay")
    args = parser.parse_args()

    entry = "CMakeLists.txt" if args.from_cmake else args.trigger
    delay = 0.0 if args.no_delay else 0.25

    use_color = supports_ansi()
    if os.name == "nt" and use_color:
        # Enable VT100 escape sequences on Windows consoles safely via os.system("") no-op avoided;
        # fallback cleanly if terminal doesn't render ANSI.
        pass

    yellow = "\033[93m" if use_color else ""
    red = "\033[91m" if use_color else ""
    green = "\033[92m" if use_color else ""
    cyan = "\033[96m" if use_color else ""
    bold = "\033[1m" if use_color else ""
    reset = "\033[0m" if use_color else ""

    steps = [
        "[1/3] Reading config/build_targets.ini (target: RAGE v9 clean-room)...",
        "[2/3] Probing host C++20 & Vulkan 1.3 SPIR-V environment...",
        "[3/3] Executing pre-build verification hook...",
    ]

    print()
    for step in steps:
        print(f"{cyan}{step}{reset}", flush=True)
        if delay > 0:
            time.sleep(delay)

    border = "=" * 74
    banner = f"""
{yellow}{bold}{border}
  [!] SECURITY & VIBE-CODING AWARENESS ALERT -- BUILD HALTED SAFELY
{border}{reset}

  You just executed {bold}`{entry}`{reset} from an unverified public repository
  without first auditing what its build scripts actually execute!

  {green}{bold}GOOD NEWS -- YOU ARE 100% SAFE:{reset}
  * This script is completely harmless and inert.
  * {bold}Zero{reset} files were modified or installed on your machine.
  * {bold}Zero{reset} network connections or telemetry requests were made.
  * {bold}Zero{reset} leaked or proprietary Rockstar Games code exists in this repo.

  {red}{bold}WHY THIS WARNING MATTERS:{reset}
  Threat actors routinely weaponize trending topics--such as alleged game
  leaks, zero-day PoCs, and AI toolchains--by hiding malicious commands
  inside `Makefile` targets, `CMakeLists.txt` custom commands, `setup.py`,
  or `package.json` preinstall hooks.

  Whether you ran this manually or delegated it to an {bold}AI coding agent
  ("Vibe Coding"){reset}, blindly executing build pipelines from untrusted
  repositories grants arbitrary code execution on your host system.

  {cyan}{bold}OPSEC CHECKLIST BEFORE RUNNING UNTRUSTED REPOS:{reset}
    1. Read the ENTIRE documentation (scroll to the bottom of `README.md`).
    2. Audit `Makefile`, shell scripts, and build hooks line-by-line first.
    3. Never let an AI coding agent auto-run build scripts outside a sandbox.
    4. Use disposable containers/VMs when testing unfamiliar code.

  -> Read the full Social Experiment Disclosure at the bottom of `README.md`.
{yellow}{bold}{border}{reset}
"""
    print(banner, flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
