---
title: PQ-Proof PQC migration check
date: 2027-01-01 18:17:21 +00:00
tags:
  - g1mn
  - GitHub Actions
draft: false
repo: https://github.com/g1mn/pqproof
marketplace: https://github.com/marketplace/actions/pq-proof-pqc-migration-check
version: v0.19.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The pqproof GitHub Action automates offline static analysis of RSA, ECDSA, and other quantum-vulnerable public-key cryptography used in software projects. It generates CBOMs (CSV and CycloneDX 1.7) before and after a PQC migration to identify and report instances of classical public-key crypto in the codebase. The action provides a clear inventory of vulnerable keys found during static analysis, allowing teams to assess their risk posture before implementing quantum-resistant cryptographic solutions.
---


Version updated for **https://github.com/g1mn/pqproof** to version **v0.19.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pq-proof-pqc-migration-check) to find the latest changes.

## Action Summary

The pqproof GitHub Action automates offline static analysis of RSA, ECDSA, and other quantum-vulnerable public-key cryptography used in software projects. It generates CBOMs (CSV and CycloneDX 1.7) before and after a PQC migration to identify and report instances of classical public-key crypto in the codebase. The action provides a clear inventory of vulnerable keys found during static analysis, allowing teams to assess their risk posture before implementing quantum-resistant cryptographic solutions.

## What's Changed

PQ-Proof v0.19.0. Finds the classical public-key crypto left in your code and checks, offline, that a post-quantum migration is finished, with a hashed evidence record.
See CHANGELOG.md for what changed and whether verdicts can move ("Verdict impact").

- Python package: `pip install pqproof` (console command `pqproof`)
- tls_probe binaries for TLS live checks: download the one for your machine and SHA256SUMS into one folder, run `shasum -a 256 -c --ignore-missing SHA256SUMS`, then set `PROBE_BIN_DIR` to that folder.
- BUILDINFO records the Go version, build flags and source hashes. pqproof-*.cdx.json is the CycloneDX SBOM of the package, with the tls_probe binaries and the external programs PQ-Proof runs (bash, OpenSSL, keytool).
- Check where an asset came from: `gh attestation verify <file> --repo g1mn/pqproof`. pqproof-v0.19.0-provenance.intoto.jsonl is the same provenance as a Sigstore bundle, for checks without the attestation API (`--bundle`). The wheel also has an SBOM attestation (`--predicate-type https://cyclonedx.org/bom`).

