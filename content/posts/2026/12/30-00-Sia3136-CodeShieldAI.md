---
title: CodeShield Offline Security Scanner
date: 2026-12-30 00:34:05 +00:00
tags:
  - Sia3136
  - GitHub Actions
draft: false
repo: https://github.com/Sia3136/CodeShieldAI
marketplace: https://github.com/marketplace/actions/codeshield-offline-security-scanner
version: v6.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  CodeShieldAI is a comprehensive, offline-first security scanner and hybrid ML platform that detects various vulnerabilities in code, including leaked secrets, large files, vulnerable transitive lockfiles, unsafe archives, cross-file taint flows, and calibrated risk signals. It automates the detection of these issues for developers and CI/CD pipelines, providing a 100% offline experience while also offering a live cloud web platform for verification and insights.
---


Version updated for **https://github.com/Sia3136/CodeShieldAI** to version **v6.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/codeshield-offline-security-scanner) to find the latest changes.

## Action Summary

CodeShieldAI is a comprehensive, offline-first security scanner and hybrid ML platform that detects various vulnerabilities in code, including leaked secrets, large files, vulnerable transitive lockfiles, unsafe archives, cross-file taint flows, and calibrated risk signals. It automates the detection of these issues for developers and CI/CD pipelines, providing a 100% offline experience while also offering a live cloud web platform for verification and insights.

## What's Changed

### CodeShieldAI v6.0.0 — Streaming Scale, Precision, Full-History Secrets & Live Cloud Split

**Highlights:**
- **Smart `>5 MB` Streaming & Unlimited Local Timeout (`v5.3`):** `8 KB` binary/minified peek + `1 MB` overlapping chunk streaming (`4 KB` overlap, exact line numbers), local default `--timeout 0`, SQLite `file_scan_cache` (**`6.96x–30.08x`** warm repeat speedup), `--workers`, `--no-cache`, `--progress`.
- **Precision & Noise Reduction (`v5.4`):** `--skip-tests` skips colocated `*_test.go`/`test_*.py`/`*_test.py`/`*_test.rs`/`benches/` (`cobra: 4 -> PASS 0`, `logrus: 8 -> WARN 4 / 0 BLOCK`, `gin: 17 -> 3`); offline OSV skips `295` duplicate/withdrawn & downgrades `239` open-ended entries to `LOW`; bounded C89 numeric `sprintf` downgraded; clearer `CWE-502` `pickle` guidance (`safetensors`/`ONNX`).
- **Streaming Full-History Secret Scanner (`v5.5`):** `git log --all --no-merges --no-textconv --no-ext-diff -p -U0 --diff-filter=AM`, incremental SQLite checkpoint (`0.28–0.35s`), `(rule_id, sha256)` dedup, `still_in_head`, shallow-clone warnings, and `--all --with-history`.
- **Live Cloud Split & Supply Chain (`v5.1`–`v5.2`):** Vercel → Fly.io (`116 MB`) → Modal (`5.81 GB` ONNX), GHCR images, weekly `db-latest` OSV cron + `.sha256`, SSRF/DNS-rebinding hardening, strict CORS, async jobs.
- **Verified Benchmarks & Statistical Rigor:** **14/14** offline CI suites PASS, `53+` real-world repos, 10,000-resample 95% bootstrap CIs (`z = 104.71, p < 1e-16` FPR reduction vs GraphCodeBERT), **`96.4%` less noise than Bandit** on `flask`+`requests`, and **`15,164` commits streamed in `53.29s`**. See [`testresults.md`](https://github.com/Sia3136/CodeShieldAI/blob/v6.0.0/testresults.md).

**Install offline wheel (verify with `SHA256SUMS`):**
```bash
pip install codeshield-6.0.0-py3-none-any.whl
```

