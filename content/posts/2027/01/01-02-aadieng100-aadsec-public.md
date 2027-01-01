---
title: AADSec Local Security Scan
date: 2027-01-01 02:58:50 +00:00
tags:
  - aadieng100
  - GitHub Actions
draft: false
repo: https://github.com/aadieng100/aadsec-public
marketplace: https://github.com/marketplace/actions/aadsec-local-security-scan
version: v0.8.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  AADSec is a local-first code security scanner that addresses the challenges of cloud-based scanners by running all security checks locally on your machine. It eliminates duplicate warnings, prioritizes findings using CISA KEV + EPSS, and ensures patches are re-scanned in isolation before application. The action provides 4 parallel native engines for scanning code, secrets, dependencies, IaC, and AI coding agents without sending any source-code bytes to an LLM during scans or report generation.
---


Version updated for **https://github.com/aadieng100/aadsec-public** to version **v0.8.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/aadsec-local-security-scan) to find the latest changes.

## Action Summary

AADSec is a local-first code security scanner that addresses the challenges of cloud-based scanners by running all security checks locally on your machine. It eliminates duplicate warnings, prioritizes findings using CISA KEV + EPSS, and ensures patches are re-scanned in isolation before application. The action provides 4 parallel native engines for scanning code, secrets, dependencies, IaC, and AI coding agents without sending any source-code bytes to an LLM during scans or report generation.

## What's Changed

## AADSec v0.8.0

**AADSec — local-first code security scanner**

### Highlights
- **4 native parallel engines (`~242 MiB` compressed / `-42.6 %` smaller image, zero Python runtime)**: `ghcr.io/aadieng100/aadsec-runner:0.8.0` runs **Opengrep 2.2.0**, **Trivy 0.77.0** (`vuln` + IaC `misconfig` for Terraform, Docker, Kubernetes, Helm, Kustomize, Bicep, and CloudFormation), **Gitleaks 8.30.1**, and **zizmor 1.33.1** in parallel with zero Python runtime dependencies.
- **Intra-file taint analysis (`--taint-intrafile`) & 388 clean-room rules**: `-52.6 %` fewer false positives on real-world repositories, with new rule packs covering **Next.js App Router / Prisma / IDOR**, **AI Agent & MCP security** (configs and SDKs), and **Kotlin, Swift, Bash, SQL, and GitLab CI**.
- **Faster JS/Next.js scans**: Automatic exclusion of `node_modules` and build artifacts prevents timeouts and speeds up scans on JavaScript and Next.js repositories.
- **Verification & Feedback**: Added a TypeScript compile guard, deterministic offline fixes for Docker, Kubernetes, and Go, and direct language and rule requests open to all authenticated users (including Free).

### Runner Image (`ghcr.io/aadieng100/aadsec-runner:0.8.0` — multi-arch)
- Multi-arch OCI index: `sha256:8797f7b251b1524b12219a6b816041f2e1802adcc3e9f67cc9c219682c5751d7`
- `linux/amd64`: `sha256:e614f47f67f8e9e24aed6142ebf41807f877b7b8131c387be549a6c621a92edb`
- `linux/arm64`: `sha256:f3d627bac09e5d2f290666a403ec9b35b3993710019df07efb2b6eccf2392886`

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

