---
title: "IRS FATCA v2.0.1 & OECD CbCR v2.0 XML Validator"
date: 2027-01-02 10:08:47 +00:00
tags:
  - "everlasting-data-labs"
  - GitHub Actions
draft: false
repo: "https://github.com/everlasting-data-labs/fatca-cbcr-xml"
marketplace: "https://github.com/marketplace/actions/irs-fatca-v2-0-1-oecd-cbcr-v2-0-xml-validator"
version: "v0.1.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "The GitHub Action `fatca-cbcr-xml` provides a zero-dependency Python tool for validating and converting IRS FATCA Form 8966 XML and OECD CbCR XML files, automating the process of ensuring compliance with regulatory standards. It supports strict validation and outputs SARIF reports for easy analysis. The action is designed to simplify the handling of XML data related to tax reporting regulations, offering both validation and conversion capabilities through a user-friendly interface."
---


Version updated for **https://github.com/everlasting-data-labs/fatca-cbcr-xml** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/irs-fatca-v2-0-1-oecd-cbcr-v2-0-xml-validator) to find the latest changes.

## Action Summary

The GitHub Action `fatca-cbcr-xml` provides a zero-dependency Python tool for validating and converting IRS FATCA Form 8966 XML and OECD CbCR XML files, automating the process of ensuring compliance with regulatory standards. It supports strict validation and outputs SARIF reports for easy analysis. The action is designed to simplify the handling of XML data related to tax reporting regulations, offering both validation and conversion capabilities through a user-friendly interface.

## What's Changed

Initial release of **`fatca-cbcr-xml` v0.1.0** — zero-dependency Python 3.10+ CLI & Composite GitHub Action by **Everlasting Data Labs**.

### Highlights
- **38 Deterministic Statutory Rules:** 20 rules for IRS FATCA Form 8966 XML v2.0.1 (Model 1 IGA: `urn:oecd:ties:fatca:v2`, `FATCA-001`..`FATCA-020`) + 18 rules for OECD CbCR XML v2.0 (BEPS Action 13: `urn:oecd:ties:cbc:v2`, `CBC-001`..`CBC-018`).
- **GIIN & Notice 2024-78 TIN Verification:** 19-char IRS GIIN category/format check and IRS Notice 2023-11 / Notice 2024-78 TIN relief codes (`222222222`–`999999999`).
- **CSV/JSON -> XML Conversion & Manifests:** Local offline XML builders with SHA-256 `MANIFEST.sha256` proofs.
- **CI/CD & GitHub Code Scanning Ready:** Native SARIF 2.1.0 output (`--sarif`), strict warning gating (`--strict`), and `$GITHUB_STEP_SUMMARY` reports.

### Install / Usage
- **PyPI:** `pip install fatca-cbcr-xml==0.1.0` ([`fatca-cbcr-xml`](https://pypi.org/project/fatca-cbcr-xml/0.1.0/))
- **GitHub Action:** `uses: everlasting-data-labs/fatca-cbcr-xml@v0`
- **Local-First Web Studio:** [https://fatcaxml.cuhuuhoang.com/](https://fatcaxml.cuhuuhoang.com/)

