---
title: Silsila sibling-safety gate
date: 2026-12-30 10:42:24 +00:00
tags:
  - sharifalmahmodi
  - GitHub Actions
draft: false
repo: https://github.com/sharifalmahmodi/silsila-aid
marketplace: https://github.com/marketplace/actions/silsila-sibling-safety-gate
version: v0.8.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Silsila Aid is a self-hosted platform designed to identify probable duplicate beneficiaries across organizations without sharing raw names or auto-denying aid. It uses advanced natural language processing techniques, including token Jaccard similarity and SILSILA's own method, to detect duplicates while maintaining privacy by not exposing names. The action helps in finding and resolving double-counting issues between different charitable registries, ensuring that beneficiaries are accurately identified without compromising their identities.
---


Version updated for **https://github.com/sharifalmahmodi/silsila-aid** to version **v0.8.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/silsila-sibling-safety-gate) to find the latest changes.

## Action Summary

Silsila Aid is a self-hosted platform designed to identify probable duplicate beneficiaries across organizations without sharing raw names or auto-denying aid. It uses advanced natural language processing techniques, including token Jaccard similarity and SILSILA's own method, to detect duplicates while maintaining privacy by not exposing names. The action helps in finding and resolving double-counting issues between different charitable registries, ensuring that beneficiaries are accurately identified without compromising their identities.

## What's Changed

Beneficiary-identity contract: identity rows are now validated at every boundary, so a blank id cannot merge two people.

- Empty, whitespace or None external_id is refused instead of collapsing two people into one row or minting a duplicate on every re-import; names that fold to nothing (empty, title-only, digit-only) are refused.
- A duplicate org name and an API key for a nonexistent org now give clean errors; malformed org ids/keys are refused; the CLI shows clean errors and exits 2 instead of crashing with exit 1.
- CLK validation: degenerate parameters (hashes=0, bits too small) refused, secret keys must be strings, and clk_dice refuses non-Bloom inputs that could report 1.0 for two different people; phone/household blank strings normalise to missing, never to match evidence.
- Measured on 0.7.0 vs 0.8.0: 21/21 invalid identities, 8/8 org/key cases and 12/12 CLK/evidence cases refused with 0 rows stored; controls unchanged. Results in docs/beneficiary-identity.json; rerun with scripts/beneficiary_identity_benchmark.py.

Full details in CHANGELOG.md (0.8.0).
