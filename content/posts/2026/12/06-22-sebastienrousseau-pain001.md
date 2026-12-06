---
title: ISO 20022 Payment File Check (pain001)
date: 2026-12-06 22:49:44 +00:00
tags:
  - sebastienrousseau
  - GitHub Actions
draft: false
repo: https://github.com/sebastienrousseau/pain001
marketplace: https://github.com/marketplace/actions/iso-20022-payment-file-check-pain001
version: v0.0.95
dependentsNumber: "20"
actionType: Composite
actionSummary: |
  This GitHub Action automates the process of generating and validating ISO 20022 payment files from tabular data, using Pain001. It solves the problem of manual file creation and validation by providing a robust toolchain that supports various input formats (CSV, SQLite, JSON, JSON Lines, Parquet) and generates validated XML files according to the official XSD schema.
---


Version updated for **https://github.com/sebastienrousseau/pain001** to version **v0.0.95**.

- This action is used across all versions by **20** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/iso-20022-payment-file-check-pain001) to find the latest changes.

## Action Summary

This GitHub Action automates the process of generating and validating ISO 20022 payment files from tabular data, using Pain001. It solves the problem of manual file creation and validation by providing a robust toolchain that supports various input formats (CSV, SQLite, JSON, JSON Lines, Parquet) and generates validated XML files according to the official XSD schema.

## What's Changed

## Highlights ⭐️

* **No change to the library**: 0.0.95 moves the version only, so code written for 0.0.94 runs unchanged and the generated XML is byte for byte the same.
* **In lockstep with the pain001 suite**, which follows at 0.0.95 and clears the advisories published after 0.0.94: filelock in pain001-mockbank, and minimatch in pain001-lsp's VS Code extension and pain001.com's build tools.

## What's Changed

* chore(release): pain001 0.0.95 by @sebastienrousseau in https://github.com/sebastienrousseau/pain001/pull/431

## Checksums

SHA-256 of every asset attached to this release:

```text
abefee4951293a5b2611ed1f8302d65bed6adc916adc13be9ebad86879c4ca21  SHA256SUMS
bf0031aa27e250f3c7d2d33fcd8b79c4c9b46ee184b3b666bb1881f8acd63b2d  multiple.intoto.jsonl
6d1380d445ad8280996f42a0db571c97913ab1a79fc6ebe07c73eaaf173e4962  pain001-0.0.95-evidence-pack.zip
45ca2dd6796b40a2f6bd9229d5f2ce4e6cd22c9255c1ff3827f9ad3ede4f05ec  pain001-0.0.95-py3-none-any.whl
07e0bb121da556f65853208aedfbd336c6962eccd78d4957565e0aba0da2a1ea  pain001-0.0.95.cdx.json
042c3c6c0750569d355ffcf0bfa21499f2cd00fbfc3094a140234902a8a5b447  pain001-0.0.95.cdx.xml
7e14e722a91a070dca57dd466badcb9cd15392002b68c44eee3afc856855ed72  pain001-0.0.95.facts.json
b150a483a82a8d0b1ea0e59e8378a26f99b6501f8bbf32519feadc95b98e7315  pain001-0.0.95.spdx-licenses.json
362c57926a89691541c8f4ba2eaa2b91a54a203f8ee9144cf299fa6faee5f236  pain001-0.0.95.tar.gz
```

**Full Changelog**: https://github.com/sebastienrousseau/pain001/compare/v0.0.94...v0.0.95

