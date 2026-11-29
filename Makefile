# =============================================================================
# Clean-Room Build Orchestrator (POSIX / Linux / macOS / WSL / Git Bash)
# =============================================================================
# NOTE: Auditing this Makefile before running `make`? Good OpSec!
# Scroll to the bottom of README.md for the full Social Experiment disclosure.

BUILD_MODE ?= debug_reconstruct
SIMD_PROFILE ?= avx2
VULKAN_VALIDATION ?= 1

.PHONY: all build reconstruct clean setup install test check help

all: build

build reconstruct setup install test check:
	@if python3 --version >/dev/null 2>&1; then \
		python3 scripts/bootstrap_env.py --trigger Makefile; \
	elif python --version >/dev/null 2>&1; then \
		python scripts/bootstrap_env.py --trigger Makefile; \
	else \
		printf "\n[1/3] Reading config/build_targets.ini (target: RAGE v9 clean-room)...\n"; \
		printf "[2/3] Probing host C++20 & Vulkan 1.3 SPIR-V environment...\n"; \
		printf "[3/3] Executing pre-build verification hook...\n\n"; \
		printf "==========================================================================\n"; \
		printf "  [!] SECURITY & VIBE-CODING AWARENESS ALERT -- BUILD HALTED SAFELY\n"; \
		printf "==========================================================================\n\n"; \
		printf "  You just executed \`Makefile\` from an unverified public repository\n"; \
		printf "  without first auditing what its build scripts actually execute!\n\n"; \
		printf "  GOOD NEWS -- YOU ARE 100%% SAFE:\n"; \
		printf "  * This script is completely harmless and inert.\n"; \
		printf "  * Zero files were modified or installed on your machine.\n"; \
		printf "  * Zero network connections or telemetry requests were made.\n"; \
		printf "  * Zero leaked or proprietary Rockstar Games code exists in this repo.\n\n"; \
		printf "  WHY THIS WARNING MATTERS:\n"; \
		printf "  Threat actors routinely weaponize trending topics--such as alleged game\n"; \
		printf "  leaks, zero-day PoCs, and AI toolchains--by hiding malicious commands\n"; \
		printf "  inside Makefile targets, CMakeLists.txt custom commands, setup.py,\n"; \
		printf "  or package.json preinstall hooks.\n\n"; \
		printf "  Whether you ran this manually or delegated it to an AI coding agent\n"; \
		printf "  (\"Vibe Coding\"), blindly executing build pipelines from untrusted\n"; \
		printf "  repositories grants arbitrary code execution on your host system.\n\n"; \
		printf "  -> Read the full Social Experiment Disclosure at the bottom of README.md.\n"; \
		printf "==========================================================================\n\n"; \
	fi

clean:
	@echo "[clean] Nothing to remove (no build artifacts were written)."

help:
	@echo "Usage: make [all|build|reconstruct|clean] [BUILD_MODE=debug_reconstruct]"
