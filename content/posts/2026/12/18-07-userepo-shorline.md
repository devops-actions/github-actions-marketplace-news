---
title: Shorline PQC scan
date: 2026-12-18 07:02:48 +00:00
tags:
  - userepo
  - GitHub Actions
draft: false
repo: https://github.com/userepo/shorline
marketplace: https://github.com/marketplace/actions/shorline-pqc-scan
version: v0.1.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action, Shorline, is designed to automatically scan Java code and Maven/Gradle projects for cryptographic vulnerabilities. It identifies algorithms that are weak now or quantum-vulnerable, lists the crypto libraries used, and generates a CycloneDX CBOM. The tool can be installed from pre-built archives or built with Rust, supports filtering based on file paths and failure conditions, and outputs reports in various formats.
---


Version updated for **https://github.com/userepo/shorline** to version **v0.1.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/shorline-pqc-scan) to find the latest changes.

## Action Summary

This GitHub Action, Shorline, is designed to automatically scan Java code and Maven/Gradle projects for cryptographic vulnerabilities. It identifies algorithms that are weak now or quantum-vulnerable, lists the crypto libraries used, and generates a CycloneDX CBOM. The tool can be installed from pre-built archives or built with Rust, supports filtering based on file paths and failure conditions, and outputs reports in various formats.

## What's Changed

Shorline 0.1.1 finds quantum-vulnerable cryptography in Java code and writes a CycloneDX CBOM and a SARIF file.

## What changed

Shorline now gives what NIST says about ending the use of quantum-vulnerable algorithms: the final NIST IR 8547, published in October 2026, and FIPS 186-5 for DSA. It reports the same findings as 0.1.0.

- **Transition dates:** the SARIF help followed the 2024 draft of IR 8547, which deprecated only the algorithms with 112 bits of security after 2030. It now follows the final report, which deprecates all the quantum-vulnerable algorithms NIST approves after 2030 and disallows them after 2035.
- **DSA:** the help and the CBOM now say that NIST no longer approves DSA for new signatures. Since 2023, FIPS 186-5 keeps it only to verify existing ones.
- **ElGamal, DHIES, ECIES, ECNR and SM2:** they had dates NIST never gave them. IR 8547 lists every quantum-vulnerable algorithm NIST approves, and these are not among them, so the help and the CBOM now say so.
- **Short keys:** the advice now says that for DSA, DHIES and ElGamal a longer key is not enough, since NIST does not approve them for new use.
- **Library:** `shorline-core` adds `Concern::nist_transition` and deprecates `Verdict::deadline`.

## Downloads

| System | Archive |
|---|---|
| Linux, x86-64 | `shorline-0.1.1-x86_64-unknown-linux-musl.tar.gz` |
| Linux, ARM64 | `shorline-0.1.1-aarch64-unknown-linux-musl.tar.gz` |
| macOS, Apple silicon | `shorline-0.1.1-aarch64-apple-darwin.tar.gz` |
| Windows, x86-64 | `shorline-0.1.1-x86_64-pc-windows-msvc.zip` |

The Linux programs are static and run on any distribution.

The programs themselves are not signed. macOS may refuse to start one downloaded with a browser: allow it under System Settings > Privacy & Security, or run `xattr -d com.apple.quarantine shorline` in its directory. Windows may warn before its first start.

Each archive has a build attestation, a signed record of the workflow and the tag it was built from. To check it with the GitHub CLI:

```
gh attestation verify <archive> --repo userepo/shorline --signer-workflow userepo/shorline/.github/workflows/release.yml --source-ref refs/tags/v0.1.1
```

SHA-256 checksums, also in `SHA256SUMS`:

```
5a9fc65ac90aa38429d46257830f8c6400cfa73393dff8e39632d48096e2b9cb  shorline-0.1.1-aarch64-apple-darwin.tar.gz
59c4ea26e36c8034266a982d9da7ecf008b80efa5e2abce3a722be31898d3bda  shorline-0.1.1-aarch64-unknown-linux-musl.tar.gz
4d2f5a5bebdf28b15d7a47e26b7e8e86889e75f9511bb407d1d6b8720c6e108d  shorline-0.1.1-x86_64-pc-windows-msvc.zip
7c791da89f4406471e4ec288c3d4385b67a8c97a4eb309ccbb5d8d45c5dc34f9  shorline-0.1.1-x86_64-unknown-linux-musl.tar.gz
```


