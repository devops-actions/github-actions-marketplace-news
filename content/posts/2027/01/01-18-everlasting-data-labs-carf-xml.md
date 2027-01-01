---
title: OECD CARF v2.0 & EU DAC8 XML Validator
date: 2027-01-01 18:07:49 +00:00
tags:
  - everlasting-data-labs
  - GitHub Actions
draft: false
repo: https://github.com/everlasting-data-labs/carf-xml
marketplace: https://github.com/marketplace/actions/oecd-carf-v2-0-eu-dac8-xml-validator
version: v0.1.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action validates OECD CARF v2.0, EU DAC8, and EU DAC7 XML files offline using pure Python 3.10+ standard libraries, performing TIN checksum verification across 35 countries and ensuring compliance with AEOI structural and semantic standards. It's designed for zero-dependency, air-gap safe operations without network access or write permissions.
---


Version updated for **https://github.com/everlasting-data-labs/carf-xml** to version **v0.1.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/oecd-carf-v2-0-eu-dac8-xml-validator) to find the latest changes.

## Action Summary

This GitHub Action validates OECD CARF v2.0, EU DAC8, and EU DAC7 XML files offline using pure Python 3.10+ standard libraries, performing TIN checksum verification across 35 countries and ensuring compliance with AEOI structural and semantic standards. It's designed for zero-dependency, air-gap safe operations without network access or write permissions.

## What's Changed

## What's New in `carf-xml` v0.1.1

Local-first, zero-dependency Python 3.10+ CLI and offline Composite GitHub Action for pre-flight validation of **OECD CARF v2.0**, **EU DAC8**, and **EU DAC7** (`DPI_OECD`) AEOI XML filings — zero network calls, zero PII telemetry.

### Highlights
- **2027 Filing Deadline & Portal Guide:** Updated README with the 2027 EU DAC8 / OECD CARF v2.0 filing calendar (including **Netherlands Belastingdienst Jan 31, 2027**, **UK HMRC May 31, 2027**, and EU-27 national portal timelines) plus side-by-side CLI vs. offline Studio reference.
- **2027 CARF / DAC8 Error Code Reference:** Added [`docs/carf-dac8-error-codes-2027.md`](https://github.com/everlasting-data-labs/carf-xml/blob/v0.1.1/docs/carf-dac8-error-codes-2027.md) covering common XSD, TIN checksum, `DocRefId` uniqueness, ISO 4217 / ISO 3166-1, and schema rejection codes.
- **GitHub Actions `$GITHUB_STEP_SUMMARY` & SARIF 2.1.0:** Enhanced workflow summary output alongside GitHub Code Scanning SARIF annotations and offline Studio remediation links.
- **PyPI `carf-xml==0.1.1` & Semver Release Workflow:** `pip install carf-xml==0.1.1` now available on PyPI alongside the Composite Action (`uses: everlasting-data-labs/carf-xml@v0.1.1` or `@v0`).

### Quick Start (GitHub Action)
```yaml
- uses: everlasting-data-labs/carf-xml@v0.1.1
  with:
    files: "filings/2026/*.xml"
    upload-sarif: "true"
```

### Companion Offline Browser Studio
Need visual XML error remediation, CSV-to-CARF XML conversion, or non-technical compliance sign-off (100% client-side, zero upload)? Visit [carfxml.cuhuuhoang.com](https://carfxml.cuhuuhoang.com/).
