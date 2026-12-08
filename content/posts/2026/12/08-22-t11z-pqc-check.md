---
title: pqc-check
date: 2026-12-08 22:56:10 +00:00
tags:
  - t11z
  - GitHub Actions
draft: false
repo: https://github.com/t11z/pqc-check
marketplace: https://github.com/marketplace/actions/pqc-check
version: v1.0.0
dependentsNumber: "7"
actionType: Composite
actionSummary: |
  pqc-check is a GitHub Action designed to enforce PQC (Post-Quantum Cryptography) readiness in CI/CD pipelines. It checks for classical cryptography vulnerabilities such as RSA, ECDSA, and EdDSA keys, sorts them into migration phases based on urgency, and fails the build if new vulnerabilities are detected or existing ones exceed their deadlines. The action is deterministic and supports various platforms, including GitHub Actions, GitLab CI, Bitbucket Pipelines, Azure Pipelines, Jenkins, and others. It outputs reports in formats like SARIF, JSON, JUnit, Markdown, and can be integrated into workflows for continuous security monitoring.
---


Version updated for **https://github.com/t11z/pqc-check** to version **v1.0.0**.

- This action is used across all versions by **7** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pqc-check) to find the latest changes.

## Action Summary

pqc-check is a GitHub Action designed to enforce PQC (Post-Quantum Cryptography) readiness in CI/CD pipelines. It checks for classical cryptography vulnerabilities such as RSA, ECDSA, and EdDSA keys, sorts them into migration phases based on urgency, and fails the build if new vulnerabilities are detected or existing ones exceed their deadlines. The action is deterministic and supports various platforms, including GitHub Actions, GitLab CI, Bitbucket Pipelines, Azure Pipelines, Jenkins, and others. It outputs reports in formats like SARIF, JSON, JUnit, Markdown, and can be integrated into workflows for continuous security monitoring.

## What's Changed

# pqc-check 1.0.0

First stable release, now on GitHub Marketplace.

pqc-check is a deterministic post-quantum cryptography (PQC) readiness gate for CI/CD
pipelines. It finds classical public-key cryptography (RSA, ECDSA, EdDSA, ECDH, DH), sorts
every finding into a migration phase and fails the build only on **new** quantum-vulnerable
cryptography or on accepted findings that miss their deadline.

## Highlights

- **Deterministic:** files from `git ls-files`, deadlines checked against the commit date,
  sorted output without timestamps or absolute paths. Same commit, same result.
- **A ratchet, not a wall:** existing findings go into a committed baseline with optional
  per-phase deadlines; stale entries and overdue findings fail the gate.
- **Three migration phases:** 0 hygiene (disabled certificate checks, committed private
  keys, RSA-1024), 1 key exchange and data encrypted to public keys
  (harvest now, decrypt later), 2 signatures and key inventory.
- **Built-in rule packs:** `kex`, `secrets`, `primitive` (11 languages plus dependency
  manifests), `iac` (KMS and certificate key specs), `agility`, `hygiene`. Custom rule
  packs in TOML, with their examples run as tests.
- **Native reports:** text, JSON, SARIF 2.1.0, GitLab Code Quality, JUnit, Markdown.
- **Runs everywhere:** GitHub Action, GitLab CI template, Bitbucket Pipelines, Azure
  Pipelines, Jenkins, generic shell script, container image (`ghcr.io/t11z/pqc-check:1.0.0`)
  and a pre-commit hook.
- **No dependencies:** Python 3.11+ standard library only.

## Stability

From 1.0.0 on, these interfaces follow semantic versioning: CLI flags, exit codes
(`0` passed, `1` gate failed, `2` usage or configuration error), the configuration schema,
the baseline format, fingerprint version `v1`, rule ids (never reused), and the GitHub
Action's inputs and outputs.

## Upgrading from 0.2.0

No functional changes: rules, findings and fingerprints are identical, and baselines stay
valid. Change the version in your pipeline from `v0.2.0` / `0.2.0` to `v1.0.0` / `1.0.0`.

## Quick start (GitHub Actions)

    - uses: actions/checkout@v4
    - uses: actions/setup-python@v5
      with:
        python-version: "3.13"
    - uses: t11z/pqc-check@v1.0.0

Full history: [CHANGELOG.md](CHANGELOG.md).
