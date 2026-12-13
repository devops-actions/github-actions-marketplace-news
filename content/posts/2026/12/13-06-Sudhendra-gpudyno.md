---
title: gpudyno Pre-Flight GPU Gate
date: 2026-12-13 06:45:09 +00:00
tags:
  - Sudhendra
  - GitHub Actions
draft: false
repo: https://github.com/Sudhendra/gpudyno
marketplace: https://github.com/marketplace/actions/gpudyno-pre-flight-gpu-gate
version: v0.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **`gpudyno` is a tool that predicts GPU performance on CPUs, automating tasks such as tracing PyTorch models and Triton/CUDA kernels, estimating VRAM usage, detecting OOM risks, and optimizing model latency. It helps developers catch issues before deploying to cloud GPUs, reducing waste of compute resources.**
---


Version updated for **https://github.com/Sudhendra/gpudyno** to version **v0.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/gpudyno-pre-flight-gpu-gate) to find the latest changes.

## Action Summary

**`gpudyno` is a tool that predicts GPU performance on CPUs, automating tasks such as tracing PyTorch models and Triton/CUDA kernels, estimating VRAM usage, detecting OOM risks, and optimizing model latency. It helps developers catch issues before deploying to cloud GPUs, reducing waste of compute resources.**

## What's Changed

**Predict GPU performance on your CPU.**

First public `v0.2.0` release of `gpudyno` (Apache-2.0), live on [PyPI](https://pypi.org/project/gpudyno/0.2.0/), [gpudyno.dev](https://gpudyno.dev), and [Scalar Docs](https://gpudyno.dev/docs/).

### Highlights
- **Zero-GPU PyTorch Dry-Run (`gpudyno dryrun`):** Traces unmodified PyTorch models on CPU via `FakeTensorMode` with zero GPU and zero weight RAM. Catches shape/dtype crashes, computes VRAM breakdown and OOM risk, predicts H200 step latency (95% CI), and flags unfused elementwise chains. Compatible with PyTorch 2.4 through 2.15+.
- **Speed-of-Light Headroom Oracle (`gpudyno sol`):** Reports `% of H200 SOL`, recoverable microseconds, fusion wins, and an explicit `stop_optimizing` budget flag for engineers and coding agents.
- **Noise-Aware Diff & GitHub Actions PR Gate (`gpudyno diff` / `Sudhendra/gpudyno@v0.2.0`):** Compares baseline vs candidate on CPU with 6% H200 hardware noise-floor abstention, VRAM/OOM checks, monthly fleet cost delta, and sticky PR comments on CPU-only `ubuntu-latest` runners.
- **MCP Server (`gpudyno mcp`):** Spec-compliant JSON-RPC 2.0 stdio server with 8 read-only tools (`dryrun_script`, `sol_headroom`, `diff_variants`, `predict_op`, `analyze_kernel`, `rank_kernels`, `size_workload`, `certify_receipt`), 2 resources, and strict `stdout` isolation for Claude Code, Cursor, and Codex.
- **Compiler-IR Kernel Ranker (`gpudyno predict kernel` / `gpudyno rank`):** Parses `ptxas -v` register/SMEM/spill reports, Hopper SM90A occupancy, WGMMA/TMA instructions, and Triton `@triton.autotune` configs.
- **Multi-GPU LLM Sizer (`gpudyno size`):** Compares H200, H100, A100, and L40S for VRAM fit (weights + KV cache), TTFT, tok/s/user, and `$/1M tokens`.
- **Cloud Hardware Certifier (`verify_h200.py` + `gpudyno certify`):** 60-second thermal soak, 20 Hz NVML telemetry, ECC SBE/DBE deltas, PCIe H2D/D2H, and local NVMe checks with tamper-evident SHA-256 `PASS / DEGRADED / LEMON` receipts.

### Blind Bare-Metal H200 SXM Validation
- **5.03% MAPE** | **3.74% median APE** | **Kendall tau = 0.974** | **84.6% 95%-CI coverage** across 13 workloads (`data/real_h200_runpod.json`)
- Held-out Llama-3 8B block (fused RMSNorm): `1,370.93 us` predicted vs `1,382.93 us` measured (**-0.9%**)
- Held-out Llama-3 8B block (unfused RMSNorm): `1,520.05 us` predicted vs `1,558.50 us` measured (**-2.5%**)

### Install
```bash
uvx gpudyno dryrun model.py
# or
pip install --index-url https://download.pytorch.org/whl/cpu torch
pip install gpudyno
```
