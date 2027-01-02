---
title: "EU MiCA xBRL-CSV Validator (EBA 4.1 / 4.2)"
date: 2027-01-02 10:30:01 +00:00
tags:
  - "everlasting-data-labs"
  - GitHub Actions
draft: false
repo: "https://github.com/everlasting-data-labs/mica-xbrl"
marketplace: "https://github.com/marketplace/actions/eu-mica-xbrl-csv-validator-eba-4-1-4-2"
version: "v0.1.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "The GitHub Action `mica-xbrl` is a zero-dependency Python tool that automates the validation, packaging, and auditing of EU MiCA (Regulation (EU) 2023/1114) xBRL-CSV files according to EBA Reporting Framework 4.1 / 4.2. It provides features for checking compliance with detailed MICA rules, generating structured reports, and exporting SARIF results. The action can be used in CI/CD pipelines or as a standalone tool for developers to validate their MiCA xBRL-CSV submissions offline."
---


Version updated for **https://github.com/everlasting-data-labs/mica-xbrl** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/eu-mica-xbrl-csv-validator-eba-4-1-4-2) to find the latest changes.

## Action Summary

The GitHub Action `mica-xbrl` is a zero-dependency Python tool that automates the validation, packaging, and auditing of EU MiCA (Regulation (EU) 2023/1114) xBRL-CSV files according to EBA Reporting Framework 4.1 / 4.2. It provides features for checking compliance with detailed MICA rules, generating structured reports, and exporting SARIF results. The action can be used in CI/CD pipelines or as a standalone tool for developers to validate their MiCA xBRL-CSV submissions offline.

## What's Changed

Initial release of `mica-xbrl` (`v0.1.0`) — zero-dependency EU MiCA Supervisory Reporting (EBA Framework 4.1 / 4.2 ART/EMT/CASP) `xBRL-CSV` validator, PKZIP builder, Article 23 threshold checker, Composite GitHub Action, and hardened non-root Alpine container.

### Highlights
- **36 Deterministic EBA MiCA 4.1/4.2 Validation Rules (`MICA-001`–`MICA-036`):** Enforces EBA archive layout, UTF-8 no-BOM LF-only CSV, ISO 17442 LEI MOD-97-10 checksums, `FilingIndicators.csv` parity across `S_01.00`–`S_09.00`, Art. 36/54 Reserve Coverage (`>=100%`), Art. 38 Liquid Cash Deposits (`>=30%`/`60%`), Custodian Concentration (`<=25%`/`15%`), Art. 23 Means-of-Exchange caps (`1M txns` / `EUR 200M/day`), Art. 22(3) CASP checks, and Art. 35/58 Own Funds.
- **GitHub Action + SARIF 2.1.0:** Use `everlasting-data-labs/mica-xbrl@v0` in CI/CD with optional SARIF 2.1.0 Code Scanning upload and `$GITHUB_STEP_SUMMARY` reports.
- **PyPI Package:** `pip install mica-xbrl==0.1.0` (Python 3.10+, stdlib only).
- **Hardened Multi-Arch Container:** `docker run --rm --network=none --read-only --cap-drop=ALL ghcr.io/everlasting-data-labs/mica-xbrl:latest sample issuer --validate --strict`.
- **Browser-Local Web Studio:** [https://micaxbrl.cuhuuhoang.com/](https://micaxbrl.cuhuuhoang.com/) (zero server uploads).
