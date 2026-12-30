---
title: QuantumSafe Scanner
date: 2026-12-30 01:27:52 +00:00
tags:
  - Danny-397
  - GitHub Actions
draft: false
repo: https://github.com/Danny-397/Quantum-Safe-Scan
marketplace: https://github.com/marketplace/actions/quantumsafe-scanner
version: v0.4.10
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  QuantumSafe is a security tool that scans code for cryptography quantum computers will break or weaken, scores the risk 0-100, and provides NIST-approved replacements. It uses static analysis to identify cryptographic vulnerabilities in various programming languages, maps them to their NIST standards, and offers solutions for fixing them.
---


Version updated for **https://github.com/Danny-397/Quantum-Safe-Scan** to version **v0.4.10**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/quantumsafe-scanner) to find the latest changes.

## Action Summary

QuantumSafe is a security tool that scans code for cryptography quantum computers will break or weaken, scores the risk 0-100, and provides NIST-approved replacements. It uses static analysis to identify cryptographic vulnerabilities in various programming languages, maps them to their NIST standards, and offers solutions for fixing them.

## What's Changed


### Security
- **Links that lead out of the scanned folder are no longer followed.** A
  repository can contain a symbolic link that points anywhere on the computer
  running the scan. Up to 0.4.9 the scanner opened the target of such a file
  link: a source file or dependency list elsewhere on the machine was scanned
  as if it belonged to the repository, and any line it flagged appeared in the
  report. A link to an endless device such as `/dev/zero` could make the scan
  hang or run out of memory. These links are now skipped in the source,
  `--taint` and dependency passes; links to files inside the scanned folder
  still work. Upgrade if you scan repositories you do not trust.

### Changed
- **Size limits on two more passes.** Dependency manifests and lockfiles over
  10 MB are skipped, and `--taint`'s cross-file pass now skips Python files over
  2 MB, the limit the main scan already had.

### Fixed
- **Each CBOM location listed once.** A library that provides several
  algorithms (`cryptography` provides RSA, ECC, DSA and DH) repeated its
  manifest or lockfile line once per algorithm in `evidence.occurrences`.


