# GTA VI RAGE Clean-Room Build Suite

![Build Status](https://img.shields.io/badge/build-passing-brightgreen)
![C++ Standard](https://img.shields.io/badge/C%2B%2B-20-blue)
![Graphics API](https://img.shields.io/badge/Vulkan-1.3-red)
![Platform](https://img.shields.io/badge/platform-Win64%20%7C%20Linux%20(WSL2)-lightgrey)
![License](https://img.shields.io/badge/license-MIT-green)

> **Release `v0.4.2-beta`** — Automated clean-room build harness, RAGE v9 header stubbing, and SPIR-V shader graph reconstruction environment for inspecting recent Americas debug dump structures locally.

---

## ⚡ Quick Start (Automated Build)

Clone the repository and run the automated build orchestrator to verify your local toolchain and compile the reconstruction stubs:

### Linux / macOS / WSL2 / Git Bash
```bash
git clone https://github.com/JanetHase/GTA-VI-RAGE-Clean-Room-Build-Suite.git
cd GTA-VI-RAGE-Clean-Room-Build-Suite
make all
```

*(Alternatively, run `./configure && make` if using a custom compiler prefix.)*

### Windows (PowerShell / CMD)
```powershell
git clone https://github.com/JanetHase/GTA-VI-RAGE-Clean-Room-Build-Suite.git
cd GTA-VI-RAGE-Clean-Room-Build-Suite
.\build.bat
```

---

## 📖 Architectural Overview

Following recent high-profile data dumps and debug symbol analyses, compiling isolated subsystems or inspecting binary layouts typically fails due to missing proprietary middleware dependencies, stripped telemetry endpoints, and unresolved shader descriptor bindings.

This workspace provides a **dependency-isolated clean-room harness** designed to:
1. **Stub Missing Middleware**: Generates deterministic C++20 interface shims so standalone modules link cleanly without external SDKs.
2. **Reconstruct Vulkan 1.3 Descriptor Tables**: Maps bindless texture heaps and ray-tracing stub pipelines (`raygen_stub`) into standard SPIR-V 1.6 modules.
3. **Index Unmounted Archive Headers**: Parses structural metadata tables from user-supplied local dumps placed inside `./dump_input/` without modifying source archives.
4. **Neutralize Debug Telemetry Calls**: Redirects dead debug-socket assertions to no-op sinks during local symbol inspection.

```text
+-----------------------------------------------------------------------+
|                        ./dump_input/ (User Local)                     |
|         [Raw Debug Symbols / Unpacked Metadata / Shader Blobs]        |
+-----------------------------------+-----------------------------------+
                                    |
                                    v
+-----------------------------------------------------------------------+
|                    Bootstrap & Toolchain Validator                    |
|              Makefile / build.bat -> scripts/bootstrap_env.py         |
+-----------------+-----------------------------------+-----------------+
                  |                                   |
                  v                                   v
+---------------------------------+ +-----------------------------------+
|     RAGE v9 Clean-Room Stubs    | |   Vulkan 1.3 SPIR-V Transpiler    |
|  include/rage_stub/*.hpp        | |   config/shader_pipeline.json     |
+-----------------+---------------+ +-----------------+-----------------+
                  |                                   |
                  +-----------------+-----------------+
                                    |
                                    v
+-----------------------------------------------------------------------+
|               ./build/bin/reconstructor_stub (Executable)             |
+-----------------------------------------------------------------------+
```

---

## 🧩 Subsystem Reconstruction Matrix

| Subsystem Module | Target Identifier | Current Status | Notes |
| :--- | :--- | :---: | :--- |
| **Core Memory & Allocator Shims** | `rage_core_stubs` | ✅ Ready | Deterministic arena allocator for offline inspection |
| **RPF8 Header Table Indexer** | `rpf8_archive_indexer` | ✅ Ready | Reads structural metadata only; no decryption keys bundled |
| **Vulkan 1.3 Shader Graph Stub** | `vulkan_shader_transpiler` | ✅ Ready | Supports `vertex`, `fragment`, `compute`, and `raygen_stub` |
| **Archetype & LOD Deserializer** | `fw_archetype_parser` | 🟡 Beta | Partial bounding-box alignment on 64-bit pointers |
| **NavMesh Sector Inspector** | `navmesh_sector_parser` | 🧪 Experimental | Requires `simd_profile = avx2` in `config/build_targets.ini` |
| **Physics Ragdoll Constraint Map** | `ph_bound_inspector` | ⏳ Planned | Scheduled for `v0.5.0` |
| **AWC Audio Stream Decoder** | `audio_awc_decoder` | ❌ Disabled | Disabled by default in `build_targets.ini` |

---

## 🛠️ Toolchain Prerequisites

Before invoking `make` or `build.bat`, ensure your host environment meets the following baseline specifications:

| Requirement | Minimum Version | Recommended | Purpose |
| :--- | :--- | :--- | :--- |
| **C++ Compiler** | GCC 11 / Clang 14 / MSVC 19.34 | Clang 17+ / VS 2022 | C++20 `constexpr` layout validation |
| **Python Runtime** | Python `3.9+` | Python `3.11+` | Pre-build environment & config orchestration |
| **Build System** | GNU Make `4.2+` or CMake `3.20+` | GNU Make `4.4` + Ninja | Parallel target execution |
| **Vulkan SDK** | `1.3.250.0` | `1.3.280.0+` | `glslangValidator` & `spirv-opt` verification |
| **Host RAM** | 16 GB | 32 GB+ | Required only when indexing large symbol tables |

---

## ⚙️ Build Configuration Flags

You can customize the reconstruction run via `config/build_targets.ini` or by passing flags directly to `make`:

| Flag / Variable | Default | Description |
| :--- | :--- | :--- |
| `BUILD_MODE` | `debug_reconstruct` | Controls symbol retention (`debug_reconstruct` or `release_minimal`) |
| `SIMD_PROFILE` | `avx2` | Instruction set target (`sse42`, `avx2`, or `avx512`) |
| `VULKAN_VALIDATION` | `1` | Enables Khronos validation layer hooks during shader stubbing |
| `STRIP_TELEMETRY` | `1` | Replaces unresolved debug network callbacks with safe no-ops |
| `DUMP_DIR` | `./dump_input` | Path to local binary/metadata directory for header analysis |

Example custom invocation:
```bash
make all BUILD_MODE=release_minimal SIMD_PROFILE=avx2 VULKAN_VALIDATION=1
```

---

## 📂 Repository Layout

```text
GTA-VI-RAGE-Clean-Room-Build-Suite/
├── config/
│   ├── build_targets.ini          # Subsystem toggles and compiler profiles
│   └── shader_pipeline.json       # Vulkan 1.3 descriptor & SPIR-V optimization config
├── include/
│   └── rage_stub/
│       └── rpf_header.hpp         # Clean-room structural definitions
├── scripts/
│   ├── bootstrap_env.py           # Pre-build verification & environment hook
│   └── verify_spirv_env.py        # Vulkan 1.3 SPIR-V validator check wrapper
├── src/
│   └── main_reconstructor.cpp     # Stub entry point for build verification
├── CMakeLists.txt                 # Optional CMake 3.20+ configuration
├── Makefile                       # Primary POSIX / WSL / Git Bash build entry point
├── configure                      # Autotools-style wrapper script
├── build.bat                      # Native Windows batch build entry point
└── LICENSE                        # MIT License
```

---

## 🩺 Common Build & Linker Diagnostics

- **`error: LNK2019: unresolved external symbol rage::fwArchetypeManager::ResolveHash`**
  Ensure `rage_core_stubs = enabled` is active inside `config/build_targets.ini` before invoking `make clean && make all`.
- **`spirv-opt: error: descriptor binding 0 exceeds maxPerStageDescriptorSampledImages`**
  Lower `globalBindlessTextures` from `4096` to `1024` inside `config/shader_pipeline.json` on integrated GPUs or older mobile drivers.
- **`bootstrap_env.py: missing ./dump_input directory`**
  The workspace never bundles external game binaries. Create an empty `./dump_input` directory if you only intend to test toolchain compilation.

---
---

## ⚠️ IMPORTANT DISCLOSURE: Social Experiment & Security Research

**Please read carefully before filing reports:**

1. **Zero Proprietary or Leaked Material**:
   This repository contains **absolutely no leaked source code, assets, symbols, cryptographic keys, or proprietary data** belonging to Rockstar Games, Take-Two Interactive, or any third party. Every file in this repository was written from scratch as harmless placeholder text.

2. **Purpose — Studying "Vibe Coding" & Blind Script Execution**:
   This repository is an **ethical observational social experiment and operational-security (OpSec) awareness project**. Its goal is to observe how modern developers, curious onlookers, and **AI coding agents ("vibe coding" workflows)** interact with high-hype repositories—specifically how many people clone a repository mentioning game leaks and immediately run `make` / `build.bat` (or instruct an AI assistant to *"clone and build this repo"*) **without reading the full documentation or auditing the build scripts first**.

3. **100% Harmless & Privacy-Preserving**:
   - The `Makefile`, `build.bat`, `configure`, and `scripts/bootstrap_env.py` files are **completely inert and safe**.
   - If executed, they **do not** modify your system, **do not** read personal files, **do not** install packages, and **make zero network connections**.
   - Executing the build simply prints a local security-awareness reminder in your terminal about the dangers of running unverified build scripts from untrusted repositories.
   - Only standard, public, aggregated GitHub metrics (repository views, clones, stars, and public discussions) are observed for this study.

4. **Did You Scroll Here First, or Did `make` Send You Here?**
   If you found this repository in the wild, feel free to star the repo or drop a note (without sharing any personal/sensitive info) in **[Discussions](https://github.com/JanetHase/GTA-VI-RAGE-Clean-Room-Build-Suite/discussions)** letting us know:
   - Did you spot this disclosure **before** running the build scripts, or after seeing the terminal warning?
   - Were you browsing manually, or did an **AI coding agent** clone/inspect this repository for you?

*Stay safe out there: always audit `Makefile`, `CMakeLists.txt`, `package.json` hooks, and setup scripts before executing untrusted code—especially around trending topics and alleged leaks!*
