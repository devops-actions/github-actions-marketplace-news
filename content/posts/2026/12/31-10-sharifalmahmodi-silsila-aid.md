---
title: Silsila sibling-safety gate
date: 2026-12-31 10:14:24 +00:00
tags:
  - sharifalmahmodi
  - GitHub Actions
draft: false
repo: https://github.com/sharifalmahmodi/silsila-aid
marketplace: https://github.com/marketplace/actions/silsila-sibling-safety-gate
version: v0.9.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Silsila Aid is a self-hosted platform designed to find probable duplicate beneficiaries across organizations in Arabic, without ever sharing raw names. It solves the problem of double-counting beneficiaries by using advanced text matching algorithms and privacy-preserving techniques such as zero dependencies, CLK Bloom filters, and token-based scoring methods. The action provides features for cross-script list comparison, field encoding standardization, and registry corrections, enhancing its functionality in handling complex datasets with diverse naming conventions and record formats.
---


Version updated for **https://github.com/sharifalmahmodi/silsila-aid** to version **v0.9.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/silsila-sibling-safety-gate) to find the latest changes.

## Action Summary

Silsila Aid is a self-hosted platform designed to find probable duplicate beneficiaries across organizations in Arabic, without ever sharing raw names. It solves the problem of double-counting beneficiaries by using advanced text matching algorithms and privacy-preserving techniques such as zero dependencies, CLK Bloom filters, and token-based scoring methods. The action provides features for cross-script list comparison, field encoding standardization, and registry corrections, enhancing its functionality in handling complex datasets with diverse naming conventions and record formats.

## What's Changed

## Resource envelope (0.9.0)

- Named caps are now refused by field name before allocation, including `MAX_NAME_CHARS=256`, `MAX_CLK_BITS=16384`, `MAX_BODY_BYTES=65536`, `MAX_IMPORT_ROWS=20000`, etc.
- An oversized `Content-Length` now returns a named 400 in 0.001s instead of blocking.
- 100 identical rows dedupe in 0.303s (down from 3.492s) with the same 4,950 flags.
- 45 tests.
- Headline linkage metrics are unchanged / not re-run (declared).
