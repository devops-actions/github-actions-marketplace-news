---
title: DoraFolio EBA DORA RoI Validator
date: 2027-01-01 18:06:17 +00:00
tags:
  - zybric
  - GitHub Actions
draft: false
repo: https://github.com/zybric/dorafolio-roi-action
marketplace: https://github.com/marketplace/actions/dorafolio-eba-dora-roi-validator
version: v1.3.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 20
actionSummary: |
  The DoraFolio EBA DORA RoI Validator is a free, MIT-licensed GitHub Action that validates EU DORA Register of Information (Commission Implementing Regulation (EU) 2024/2956 / EBA DPM 4.0 xBRL-CSV) `.zip` archives and extracted report packages directly inside the GitHub Actions runner. It covers a comprehensive set of rules, including 104 active checks, and provides actionable CI output via file/line annotations and structured outputs. The action is zero-runtime dependency and telemetry-free by default.
---


Version updated for **https://github.com/zybric/dorafolio-roi-action** to version **v1.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/dorafolio-eba-dora-roi-validator) to find the latest changes.

## Action Summary

The DoraFolio EBA DORA RoI Validator is a free, MIT-licensed GitHub Action that validates EU DORA Register of Information (Commission Implementing Regulation (EU) 2024/2956 / EBA DPM 4.0 xBRL-CSV) `.zip` archives and extracted report packages directly inside the GitHub Actions runner. It covers a comprehensive set of rules, including 104 active checks, and provides actionable CI output via file/line annotations and structured outputs. The action is zero-runtime dependency and telemetry-free by default.

## What's Changed

## What's Changed in v1.3.0

### EBA Filing Rules v5.6 Blocking Checks, `FootNotes.csv` Validation & Strict `.IND`/`.CON` Scope Enforcement (105 Deterministic Offline Rules)

- **EBA Filing Rules v5.6 Rule 2.19 (`EBA-2.19`):** Blocks forbidden OIM `#nil` (`nilUsed`) and `#empty` (`emptyUsed`) string literals across all 15 ITS (EU) 2024/2956 templates (`b_01.01.csv`–`b_99.01.csv`); inapplicable cells must be left blank (`""`).
- **EBA Filing Rules v5.6 Rule 2.16.1 (`EBA-2.16.1`):** Blocks duplicate primary-key rows reporting conflicting ISO 4217 currencies (`factsDifferingOnlyByUnit` / `allowedDuplicates = complete`) in `B_01.02`, `B_02.01`, and `B_05.01`.
- **EBA Filing Rules v5.6 p.61 Inline Decimals Suffix (`EBA-V56-DECIMALS-SUFFIX`):** Blocks inline OIM decimals suffixes (`d-N`, `dN`, `dINF`, such as `78920030d-4` or `1000dINF`) across numeric and monetary columns using linear-time ReDoS-safe validation; precision must be declared in `reports/parameters.csv`.
- **EBA Filing Rules v5.6 p.61 Empty CSV Headers (`EBA-V56-EMPTY-HEADER`) & `FootNotes.csv` Structural Checks:** Blocks empty or trailing Excel header columns across all 15 template tables, `FilingIndicators.csv`, `parameters.csv`, and `FootNotes.csv`, and validates `FootNotes.csv` for ragged rows (`Error 809`).
- **Strict `.IND` / `.CON` Consolidation Scope (`Error 714` & `Error 103`):** Rejects unsupported `.SUB` scope suffixes in `reports/parameters.csv` `entityID` and EBA ZIP filenames per EBA DORA 4.0 reporting rules (sub-consolidated filings under DORA Art. 28(3) must use `.CON`).

### Privacy, Runtime & Licensing

- Zero runtime dependencies — runs directly on Node 20+ built-ins (`dist/index.mjs`).
- 100% offline & zero telemetry by default — zero outbound network requests unless opt-in `check-gleif: "true"` is explicitly configured (default: `"false"`).
- MIT-licensed by Zybric (`support@zybric.com`).

### Usage

```yaml
- uses: zybric/dorafolio-roi-action@v1
  with:
    path: "./dora-roi-2027.zip"
    fail-on-error: "true"
```

(`@v1` now points to `v1.3.0`; immutable tags `v1.2.4`, `v1.2.3`, `v1.2.2`, `v1.2.1`, `v1.2.0`, `v1.1.0`, and `v1.0.0` remain unchanged.)

### Links

- Free Browser-Local Validator (0 bytes uploaded): https://dorafolio.zybric.com/validator
- 1-Click Auto-Repair, Board PDF Certificates & GLEIF Monitoring: https://dorafolio.zybric.com/pricing
