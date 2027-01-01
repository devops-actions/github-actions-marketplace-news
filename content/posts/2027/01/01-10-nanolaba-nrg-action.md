---
title: Nanolaba Readme Generator
date: 2027-01-01 10:27:10 +00:00
tags:
  - nanolaba
  - GitHub Actions
draft: false
repo: https://github.com/nanolaba/nrg-action
marketplace: https://github.com/marketplace/actions/nanolaba-readme-generator
version: v1.5
dependentsNumber: "6"
actionType: Composite
actionSummary: |
  The GitHub Action "Nanolaba Readme Generator" automates the process of generating and verifying README files in multiple languages using a single template. It uses the NRG CLI to handle the translation and formatting tasks without requiring a local Java installation or Maven setup, making it suitable for projects that author their READMEs using NRG. The action is designed to be used in CI pipelines and provides options for specifying source file encoding, operation mode, and language-specific settings.
---


Version updated for **https://github.com/nanolaba/nrg-action** to version **v1.5**.

- This action is used across all versions by **6** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/nanolaba-readme-generator) to find the latest changes.

## Action Summary

The GitHub Action "Nanolaba Readme Generator" automates the process of generating and verifying README files in multiple languages using a single template. It uses the NRG CLI to handle the translation and formatting tasks without requiring a local Java installation or Maven setup, making it suitable for projects that author their READMEs using NRG. The action is designed to be used in CI pipelines and provides options for specifying source file encoding, operation mode, and language-specific settings.

## What's Changed

Tracks NRG [v1.5](https://github.com/nanolaba/readme-generator/releases/tag/v1.5). The action itself is unchanged since `v1.4.1`: no new inputs. Rolling `v1` updated to point here.

## What's new

- The docs and examples use `nrg-version: '1.5'` with its checksum.
- **If you use `sandbox: 'true'`, run it with NRG `v1.5` or newer.** In NRG 1.4 a template could get around some of the restrictions, see [GHSA-6v5c-gm36-jv5r](https://github.com/nanolaba/readme-generator/security/advisories/GHSA-6v5c-gm36-jv5r). With `nrg-version: latest` (the default) you already get 1.5; update a pinned `nrg-version` and `nrg-sha256`.

## Upgrading to NRG 1.5

NRG 1.5 changes the links of `tableOfContents` where a heading starts with an emoji or has `_`, consecutive spaces or hyphens, or punctuation between spaces: they now match GitHub's anchors. `mode: check` reports such files once, so regenerate and commit them. Badge values that were percent-encoded by hand have to be written as plain text. See the [NRG 1.5 release notes](https://github.com/nanolaba/readme-generator/releases/tag/v1.5) for details.

## Pinning the NRG jar as well as the action

```yaml
- uses: nanolaba/nrg-action@045632e8aae05e28c4a5a897dd54bf97171d5cd5  # v1.5
  with:
    file: README.src.md
    mode: check
    nrg-version: '1.5'
    nrg-sha256: 017e190aec41bf7f4f60dd91b448b156074969917fc34576fdcc6c5647a5aa25
```

## Pinning

- `@v1`: auto-updates within the v1 major.
- `@v1.5`: locked to this minor.
- `@<full-sha>`: pinned commit for supply-chain-policy compliance (recommended).

