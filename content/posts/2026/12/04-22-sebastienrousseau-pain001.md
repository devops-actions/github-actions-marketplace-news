---
title: ISO 20022 Payment File Check (pain001)
date: 2026-12-04 22:54:04 +00:00
tags:
  - sebastienrousseau
  - GitHub Actions
draft: false
repo: https://github.com/sebastienrousseau/pain001
marketplace: https://github.com/marketplace/actions/iso-20022-payment-file-check-pain001
version: v0.0.93
dependentsNumber: "20"
actionType: Composite
actionSummary: |
  The Pain001 GitHub Action automates the generation and validation of ISO 20022 payment files from tabular data. It solves problems related to manual file creation, verification, and transformation by providing a streamlined, automated workflow that integrates with various input formats (CSV, SQLite, JSON, JSON Lines, Parquet) and validates them against official XSD schemas. The action supports both command-line usage and integration into GitHub workflows for continuous integration and deployment processes.
---


Version updated for **https://github.com/sebastienrousseau/pain001** to version **v0.0.93**.

- This action is used across all versions by **20** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/iso-20022-payment-file-check-pain001) to find the latest changes.

## Action Summary

The Pain001 GitHub Action automates the generation and validation of ISO 20022 payment files from tabular data. It solves problems related to manual file creation, verification, and transformation by providing a streamlined, automated workflow that integrates with various input formats (CSV, SQLite, JSON, JSON Lines, Parquet) and validates them against official XSD schemas. The action supports both command-line usage and integration into GitHub workflows for continuous integration and deployment processes.

## What's Changed

## Highlights ⭐️

* **The wheel rebuilds byte for byte**: the tag build uses the poetry-core version `[build-system]` pins (2.5.0), and fails unless a wheel built from the source tree equals the one built from the sdist. The same build runs on every pull request, so it is proven before a tag exists.
* **Declared Python support**: the classifiers list 3.11 to 3.14, the versions CI tests, instead of whatever the build backend derives.
* **A third signing key in `KEYS.asc`**: the Secretive key that signed v0.0.92 verifies against the key list from this release on.
* **In lockstep with the pain001 suite**, which follows at 0.0.93 and publishes pain001.com and the Go and .NET SDKs that 0.0.92 could not.

## What's Changed

* chore: replace the personal email with noreply by @sebastienrousseau in https://github.com/sebastienrousseau/pain001/pull/428
* chore(release): prepare 0.0.93 by @sebastienrousseau in https://github.com/sebastienrousseau/pain001/pull/429

## Checksums

SHA-256 of every asset attached to this release:

```text
4a06cf495d0e784666c845f17edec767ca9694013ceae16421111ea406e09173  SHA256SUMS
9902dfd11f9fdf360c613d5b37513cbd7616b31176f0d23da5491061e3dd88b7  multiple.intoto.jsonl
aa91c1caf6b4333e8f9c424374696bde5977019b8a5edc544bd86d7af88844fa  pain001-0.0.93-evidence-pack.zip
edc9b93c81c9e688469c7b70af7bfa622c40a370f6aa7a4388e2a14fc0235733  pain001-0.0.93-py3-none-any.whl
82e2e90aa444fe3fa473e285ed7246ed7e0733f00ecd537e2663b7cd417c5b1a  pain001-0.0.93.cdx.json
1eaafbc703f44ba5eb53ce0b9d61d9e9890ff631d0b0f348594bb9972f62b029  pain001-0.0.93.cdx.xml
dce43c3300f93c64f5a4d454aeeb247aa0f0ea1f3b594f029023ac4218f42aec  pain001-0.0.93.facts.json
5caedf605b0667bc0b98f787d69091be3e12ee4b48ee1bd119c561a0b0ac6d4f  pain001-0.0.93.spdx-licenses.json
87678f7c3758b472e383657eb6c31604a52d4353b946cebd09f4e33677d39272  pain001-0.0.93.tar.gz
```

**Full Changelog**: https://github.com/sebastienrousseau/pain001/compare/v0.0.92...v0.0.93

