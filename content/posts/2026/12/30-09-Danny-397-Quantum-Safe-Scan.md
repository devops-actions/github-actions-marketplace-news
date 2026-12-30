---
title: QuantumSafe Scanner
date: 2026-12-30 09:23:26 +00:00
tags:
  - Danny-397
  - GitHub Actions
draft: false
repo: https://github.com/Danny-397/Quantum-Safe-Scan
marketplace: https://github.com/marketplace/actions/quantumsafe-scanner
version: v0.4.11
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  QuantumSafe scans code for cryptography that quantum computers will break, scoring it 0-100 and mapping findings to their NIST-approved replacements. It supports over 11 languages and includes a real Qiskit implementation of Shor's and Grover's algorithms, as well as from-scratch lattice key-encapsulation mechanisms.
---


Version updated for **https://github.com/Danny-397/Quantum-Safe-Scan** to version **v0.4.11**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/quantumsafe-scanner) to find the latest changes.

## Action Summary

QuantumSafe scans code for cryptography that quantum computers will break, scoring it 0-100 and mapping findings to their NIST-approved replacements. It supports over 11 languages and includes a real Qiskit implementation of Shor's and Grover's algorithms, as well as from-scratch lattice key-encapsulation mechanisms.

## What's Changed


### Security
- **Reports are no longer written through a link in the scanned folder.** A
  repository can contain a symbolic link with the same name as the report, or
  as a folder on the way to it. Writing the report then overwrote whatever the
  link pointed to. `--output` now stops with an error (exit code 2) when a link
  inside the scanned folder, or inside the checkout in GitHub Actions, leads
  the report elsewhere. Your own links outside those folders still work.
  One case is not covered: outside GitHub Actions, if you scan only a subfolder or a single file
  of a repository you do not trust and write the report somewhere else in that
  same repository, links there are not checked. Scan the whole repository or
  write the report outside it. Upgrade if you scan repositories you do not
  trust. If your workflow pins the GitHub Action's `version` input to an older
  release, change it to `0.4.11`; without a pin the Action installs the latest.

### Fixed
- **Oversized dependency files show up in the coverage section.** A manifest
  or lockfile skipped for being over 10 MB was left out without a word; it is
  now counted as `manifest_too_large`.

### Changed
- The package metadata names its license as the SPDX expression `MIT`, which
  replaces a form setuptools is removing. Building from source needs
  setuptools 77 or newer.


