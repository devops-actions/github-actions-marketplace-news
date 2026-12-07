---
title: LichenPQC — Chrome 2027 P-256 CA, 256-Bit ECC & CBOM Auditor
date: 2026-12-07 06:51:50 +00:00
tags:
  - uy2010cctv
  - GitHub Actions
draft: false
repo: https://github.com/uy2010cctv/lichen-pqc
marketplace: https://github.com/marketplace/actions/lichenpqc-chrome-2027-p-256-ca-256-bit-ecc-cbom-auditor
version: v1.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The GitHub Action provides a comprehensive offline cryptographic audit and migration suite, covering various security requirements such as Chrome's 2027 P-256 CA distrust cutoff, Google Trust Services root trust revocation, and read-only Chinese National Cryptography inventory. It uses Zero network by default, ensuring zero telemetry or subscriptions are involved, and focuses on infrastructure scope auditing for SSL/TLS certificates, SSH keys, OpenPGP keys, and Nginx configurations, among others. The action can be integrated into PR workflows to automatically block Chrome 2027 P-256 CA chains and export CycloneDX CBOM and SARIF reports.
---


Version updated for **https://github.com/uy2010cctv/lichen-pqc** to version **v1.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/lichenpqc-chrome-2027-p-256-ca-256-bit-ecc-cbom-auditor) to find the latest changes.

## Action Summary

The GitHub Action provides a comprehensive offline cryptographic audit and migration suite, covering various security requirements such as Chrome's 2027 P-256 CA distrust cutoff, Google Trust Services root trust revocation, and read-only Chinese National Cryptography inventory. It uses Zero network by default, ensuring zero telemetry or subscriptions are involved, and focuses on infrastructure scope auditing for SSL/TLS certificates, SSH keys, OpenPGP keys, and Nginx configurations, among others. The action can be integrated into PR workflows to automatically block Chrome 2027 P-256 CA chains and export CycloneDX CBOM and SARIF reports.

## What's Changed

## What's New in v1.2.0

- **Google Trust Services GTS Root R4 -> GTS Root R1 Rules**:
  - `LPQC-GTS-R4-CHAIN`: Detects `GTS Root R4` / `GTSR4` / `WE1`–`WE5` chains in full X.509 bundles and `openssl s_client -showcerts` transcripts, distinguishes managed edges (Cloudflare Universal SSL / GCP) from self-managed ACME pipelines, and outputs exact `GTS Root R1` (RSA-3072) or Let's Encrypt P-384 migration commands.
  - `LPQC-CFG-GTS-R4-PIN`: Flags pinned `GTS Root R4` / `WE1`–`WE2` settings in Certbot, acme.sh, Caddy, and Kubernetes `cert-manager` configs.
- **GitHub Action Ready (`action.yml`)**: Composite Action defaults to `v1.2.0`, verifies downloaded CLI binaries against `SHA256SUMS.txt`, emits CycloneDX 1.7 CBOM + GitHub SARIF 2.1.0, and exits with code `2` on Chrome 2027-03-15 P-256 CA blockers.
- **Verified Quality Gates**: 55/55 Rust workspace tests passing, 177.3 KiB gzipped zero-network Wasm (`connect-src 'none'`, 0 `fetch`/`XMLHttpRequest`/`WebSocket`), 8/8 cross-platform release assets.

## Live Surfaces
- 74-Domain Live Benchmark + Raw JSON: https://lichenagent.com/pqc/benchmark/
- Zero-Network Offline Wasm Web App: https://lichenagent.com/pqc/app/
- Docs & Policy Reference: https://lichenagent.com/pqc/

## Checksums & Caveats
Verify every downloaded binary against `SHA256SUMS.txt`. In v1.2.0, the macOS `.dmg` is unsigned until Apple notarization CI secrets are attached.
