---
title: AADSec Local Security Scan
date: 2026-12-30 00:15:47 +00:00
tags:
  - aadieng100
  - GitHub Actions
draft: false
repo: https://github.com/aadieng100/aadsec-public
marketplace: https://github.com/marketplace/actions/aadsec-local-security-scan
version: v0.7.4
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  AADSec is a local security scanner and target-engine patch verifier that automates common security checks for code, secrets, dependencies, IaC, and AI coding agents. It solves issues related to cloud scanners needing full access, multiple tools producing duplicate warnings, and AI agents grading their own homework without fixing underlying issues. The action provides 8 isolated engines in one pass, deterministic offline reports, a local MCP server, pre-commit hooks, and the basic GitHub Action. It also includes new features such as improved Studio delivery and workflow polish, remediation & CI/Go verification guards, scanner CLI precision, unchanged runner, BYOK fix timeout & prompt parity, and Studio UI, cancel workflow & WYSIWYS preview.
---


Version updated for **https://github.com/aadieng100/aadsec-public** to version **v0.7.4**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/aadsec-local-security-scan) to find the latest changes.

## Action Summary

AADSec is a local security scanner and target-engine patch verifier that automates common security checks for code, secrets, dependencies, IaC, and AI coding agents. It solves issues related to cloud scanners needing full access, multiple tools producing duplicate warnings, and AI agents grading their own homework without fixing underlying issues. The action provides 8 isolated engines in one pass, deterministic offline reports, a local MCP server, pre-commit hooks, and the basic GitHub Action. It also includes new features such as improved Studio delivery and workflow polish, remediation & CI/Go verification guards, scanner CLI precision, unchanged runner, BYOK fix timeout & prompt parity, and Studio UI, cancel workflow & WYSIWYS preview.

## What's Changed

## AADSec v0.7.4

### Highlights
- **One-click Ed25519 public key copy & Studio UI polish (`aadsec-agent app`)**: Added a 1-click `Copy Agency Ed25519 Public Key` control in Export & White-Label (exposing the public key only — `hex`/`PEM` + `key_id` — for direct use on [www.aadsec.xyz/verify](https://www.aadsec.xyz/verify)), independent split-scroll for `Findings`, `Report unfixed case` lock (`ValidFindingID`), `DiffStudio` isolation, `iframe` auto-print Executive PDFs, `POST /api/open-external`, `Filter priority signals`, `Solo`/`Studio` badges, `320px` scrollport with `×N` deduplication for `Reported cases`, and emoji-free `#btn-theme-toggle` controls in generated HTML reports.
- **Remediation reliability & CI/Go verification guards**: Pre-resolved GitHub Actions refs over pure-Go Git Smart HTTP v2 with anti-hallucination SHA checks, SSRF range hardening, YAML case/alias handling, and anti-removal guards for `uses:` steps; hardened the Go compile guard with `go/parser` resilience for offline modules and toolchain mismatches; fixed false `TESTS_REGRESSED` verdicts in `test_runner.go`; added synchronous cleanup on `90s` `docker create` timeouts; added bounded retry for transient `409 execution_attempt_in_progress` responses; and added an anti-403 fallback in `selfupdate`.
- **Scanner CLI precision (`aadsec`)**: Added token-boundary rule ID matching in the catalog (preventing prefix collisions such as `CKV2_AWS_6` vs `CKV2_AWS_60`), deterministic P3 noise autotriage and Checkov deduplication for non-production/test fixtures without silently dropping findings, and updated `aadsec ci init --ref` default to `v0.7.4`.
- **Unchanged 8-engine OCI runner**: The `ghcr.io/aadieng100/aadsec-runner:0.7.0` multi-arch OCI image remains unchanged in this patch release (no new container pull required; `aadsec` CLI keeps its `0.7.0` runner-aligned version stamp while shipping the `v0.7.4` CLI updates under `aadsec_0.7.4_*` assets).

### Runner Image (`ghcr.io/aadieng100/aadsec-runner:0.7.0` — unchanged)
- Multi-arch OCI index: `sha256:ed13fe7285cbec55f2c1703aea3eebe2b222fd7e2444d1462003a71f9e50ef94`
- `linux/amd64`: `sha256:e5e0ffb3573827a9aab668eae47c920e1cc271b3781fd6e4b40ccc63036b2864`
- `linux/arm64`: `sha256:7d7b3bbc9656761972ba0acfc3d7a27f3f64406c0ed242481acbd3652ceb3fef`

### Install or Update
- **macOS / Linux**:
  ```bash
  curl -fsSL https://github.com/aadieng100/aadsec-public/releases/latest/download/install.sh | sh
  ```
- **Windows (PowerShell)**:
  ```powershell
  irm https://github.com/aadieng100/aadsec-public/releases/latest/download/install.ps1 | iex
  ```
- **Existing installations (`aadsec-agent`)**:
  ```bash
  aadsec-agent update
  ```
- Verify integrity checksums against `SHA256SUMS` (`26/26` assets verified).

