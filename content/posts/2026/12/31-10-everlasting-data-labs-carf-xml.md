---
title: OECD CARF v2.0 & EU DAC8 XML Validator
date: 2026-12-31 10:54:32 +00:00
tags:
  - everlasting-data-labs
  - GitHub Actions
draft: false
repo: https://github.com/everlasting-data-labs/carf-xml
marketplace: https://github.com/marketplace/actions/oecd-carf-v2-0-eu-dac8-xml-validator
version: v0.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action performs pre-flight validation and generation of tax compliance XML submissions for the OECD CARF v2.0, EU DAC8, and EU DAC7 regulations. It uses Python's standard library to check TIN checksums, validate semantic and structural rules, and emit SARIF reports for CI/CD integration.
---


Version updated for **https://github.com/everlasting-data-labs/carf-xml** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/oecd-carf-v2-0-eu-dac8-xml-validator) to find the latest changes.

## Action Summary

This GitHub Action performs pre-flight validation and generation of tax compliance XML submissions for the OECD CARF v2.0, EU DAC8, and EU DAC7 regulations. It uses Python's standard library to check TIN checksums, validate semantic and structural rules, and emit SARIF reports for CI/CD integration.

## What's Changed

## OECD CARF v2.0, EU DAC8 & EU DAC7 AEOI XML Validator (`carf-xml` v0.1.0)

Local-first, pure-stdlib Python 3.10+ CLI and offline Composite GitHub Action for pre-flight validation of **OECD CARF v2.0**, **EU DAC8**, and **EU DAC7** (`DPI_OECD`) AEOI XML filings — zero external dependencies, zero network calls, zero PII telemetry.

### Highlights
- **35 EU-27 & OECD TIN Checksum Validators:** Format and mathematical check-digit validation across all 27 EU Member States plus `GB`, `CH`, `NO`, `US`, `CA`, `AU`, `JP`, and `SG` (ISO 7064 Mod 11,10, Dutch 11-proef, Spanish Mod 23, Italian Codice Fiscale, Polish PESEL/NIP, Belgian Mod 97, Swiss AHV13/CHE UID, Irish Mod 23, Swedish/Canadian Luhn, Australian Mod 11/89, Singapore NRIC/FIN, Japanese My Number/Corporate Number).
- **XXE-Safe CARF v2.0, EU DAC8 & EU DAC7 Validator:** Blocks `DOCTYPE`/`ENTITY` declarations (`XML-SEC-001`), verifies `MessageSpec`, `MessageTypeIndic` vs `DocTypeIndic` consistency, `CorrDocRefId`, global `DocRefId` collisions, `ReportingRCASP` nexus (`CARF801..805`), transaction codes (`CARF401..404`, `CARF501..509`, `CARF601..607`), ISO 4217 currency codes, and EU DAC7 `PlatformOperator`/`ReportableSeller`/`Consideration` structures.
- **GitHub Action CI/CD & Code Scanning Integration:** Emits **SARIF 2.1.0** reports (`--sarif`), structured JSON reports (`--json-out`), and Markdown `$GITHUB_STEP_SUMMARY` tables with `readiness-score`, `status`, `errors`, and `warnings` outputs.
- **Local RFC-4180 CSV-to-CARF XML Converter:** Groups multi-asset records per reportable user into valid CARF v2.0 XML (`carf-xml convert`).

### Quick Start (GitHub Action)
```yaml
- uses: everlasting-data-labs/carf-xml@v0
  with:
    files: "filings/*.xml"
    strict: "true"
    sarif-file: "carf-results.sarif"
```

### Companion Local-First Browser Studio
- Web Studio (100% browser-local zero-upload): https://carfxml.cuhuuhoang.com/
- 2027 EU DAC8 / OECD CARF Filing Guide: https://carfxml.cuhuuhoang.com/dac8-carf-2027-filing-guide
