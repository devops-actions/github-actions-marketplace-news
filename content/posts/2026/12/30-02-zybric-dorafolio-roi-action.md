---
title: DoraFolio EBA DORA RoI Validator
date: 2026-12-30 02:04:42 +00:00
tags:
  - zybric
  - GitHub Actions
draft: false
repo: https://github.com/zybric/dorafolio-roi-action
marketplace: https://github.com/marketplace/actions/dorafolio-eba-dora-roi-validator
version: v1.2.2
dependentsNumber: "?"
actionType: Node
nodeVersion: 20
actionSummary: |
  The GitHub Action validates EU DORA Register of Information (Commission Implementing Regulation (EU) 2024/2956 / EBA DPM 4.0 xBRL-CSV) ZIP archives and extracted report packages, ensuring they meet specific rules and regulations. It automates the process without runtime dependencies or telemetry, providing actionable CI output through annotations, Markdown summaries, structured outputs, and SARIF reports for GitHub Code Scanning.
---


Version updated for **https://github.com/zybric/dorafolio-roi-action** to version **v1.2.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/dorafolio-eba-dora-roi-validator) to find the latest changes.

## Action Summary

The GitHub Action validates EU DORA Register of Information (Commission Implementing Regulation (EU) 2024/2956 / EBA DPM 4.0 xBRL-CSV) ZIP archives and extracted report packages, ensuring they meet specific rules and regulations. It automates the process without runtime dependencies or telemetry, providing actionable CI output through annotations, Markdown summaries, structured outputs, and SARIF reports for GitHub Code Scanning.

## What's Changed

## What's Changed in v1.2.2

### EBA 2025-04-28 Master Rules & CSSF 2026-02 Guidance Alignment (101 Deterministic Offline Rules)

Expanded the offline validation engine from `56` rules in `v1.2.1` to **101 deterministic EBA / ESA / NCA rule codes** (100 active checks + 1 non-blocking `v8887_m` deactivated-rule advisory; all 13 March 2025 deactivated EBA rules are excluded from blocking):

- **Full Active EBA `v88xx_m` & Sign Rules Across `B_01.01`–`B_07.01`:** Added deterministic coverage for `v8850_m`–`v8883_m`, `v8826_m`, `v8890_m`–`v8892_m`, `v22913_s` (`B_01.02.c0110 >= 0`), and `v23716_s` (`B_02.01.c0050 >= 0`), while downgrading EBA March 2025 deactivated `v8887_m` (`B_07.01.c0090`) to a non-blocking informational advisory (`exit 0`).
- **CSSF 2026-02 Reception & Error Guidance:** Added `ICTO004` (20 MB eDesk ZIP ceiling warning), `EBA.3.11` (leading/trailing CSV cell whitespace warning), `Error 724` (empty RoI package blocking check), and `Error 807` (Ultimate Parent Undertaking master row foreign-key check for `B_05.01.c0110`).
- **Expanded LEI & EUID Checks (`VR_*`):** Added `VR_16` (`B_01.02.c0030` country reconciliation against live GLEIF when `check-gleif: "true"`), aligned `VR_23` (`B_01.02.c0060` direct parent LEI) and `VR_71` (`B_05.01`/`B_05.02` provider LEIs), and added `VR_77`/`VR_78` for additional provider LEI/EUID identifiers in `B_05.01.c0030`.
- **Diagnostic Hardening & Release Parity:** Hardened diagnostic interpolations and output sinks, rebuilt zero-dependency `dist/index.mjs`, and enforced 1:1 README rule-count parity across all 101 rule codes at `v1.2.2`.

### Privacy, Runtime & Licensing

- **Zero runtime dependencies** — runs directly on Node 20+ built-ins (`dist/index.mjs`).
- **100% offline & zero telemetry by default** — zero outbound network requests unless opt-in `check-gleif: "true"` is explicitly configured (default: `"false"`).
- **MIT-licensed** by Zybric (`support@zybric.com`).

### Usage

```yaml
- uses: zybric/dorafolio-roi-action@v1
  with:
    path: "./dora-roi-2027.zip"
    fail-on-error: "true"
```

(`@v1` now points to `v1.2.2`; immutable tags `v1.2.1`, `v1.2.0`, `v1.1.0`, and `v1.0.0` remain unchanged.)

### Links

- **Free Browser-Local Validator (0 bytes uploaded):** https://dorafolio.zybric.com/validator
- **1-Click Auto-Repair, Board PDF Certificates & GLEIF Monitoring:** https://dorafolio.zybric.com/pricing
