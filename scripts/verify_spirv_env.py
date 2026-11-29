#!/usr/bin/env python3
"""
SPIR-V Environment Check Stub.
Delegates directly to bootstrap_env.py to display the harmless OpSec notice.
"""

from pathlib import Path
import runpy
import sys

if __name__ == "__main__":
    sys.argv = [sys.argv[0], "--trigger", "scripts/verify_spirv_env.py"]
    target = Path(__file__).resolve().parent / "bootstrap_env.py"
    runpy.run_path(str(target), run_name="__main__")
