---
title: qshift PQC scan
date: 2026-12-13 06:55:02 +00:00
tags:
  - qshiftlabs
  - GitHub Actions
draft: false
repo: https://github.com/qshiftlabs/qshift
marketplace: https://github.com/marketplace/actions/qshift-pqc-scan
version: v0.2.47
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The GitHub Action **qshift** by QShift Labs automates the process of identifying quantum-vulnerable and weak cryptography in codebase. It scans various programming languages including Python, JavaScript/TypeScript, Java/Kotlin, Go, C#, C/C++, Rust, PHP, Ruby, Swift, Erlang/Elixir, Dart/Flutter, Lua, and supports Open-SSL and other cryptographic libraries. The tool provides a comprehensive report with findings, recommendations for replacements, and grades against CNSA 2.0 standards. Additionally, it includes a fix feature to rewrite weak configurations in code files, making it useful for maintaining secure and post-quantum compliant systems.
---


Version updated for **https://github.com/qshiftlabs/qshift** to version **v0.2.47**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/qshift-pqc-scan) to find the latest changes.

## Action Summary

The GitHub Action **qshift** by QShift Labs automates the process of identifying quantum-vulnerable and weak cryptography in codebase. It scans various programming languages including Python, JavaScript/TypeScript, Java/Kotlin, Go, C#, C/C++, Rust, PHP, Ruby, Swift, Erlang/Elixir, Dart/Flutter, Lua, and supports Open-SSL and other cryptographic libraries. The tool provides a comprehensive report with findings, recommendations for replacements, and grades against CNSA 2.0 standards. Additionally, it includes a fix feature to rewrite weak configurations in code files, making it useful for maintaining secure and post-quantum compliant systems.

## What's Changed

## What is new

- Fewer false findings, checked against all 252 projects of the open-source tracker:
  - C: lines in OpenSSL-style libraries that only declare or define a function (`OPENSSL_EXPORT const EVP_MD *EVP_md5(void);`, `int MD5_Init(MD5_CTX *c)`) are no longer reported as uses.
  - C#: comparisons such as `hashAlgorithm != HashAlgorithmName.SHA1` are no longer reported.
  - Ruby: comparisons such as `hash_class == Digest::MD5`, and an error message that only names the class, are no longer reported. Name-based UUIDs (version 3 and 5) are info.
  - Keys and code in `demos/`, `unittest/`, `sample-keys/` and `example-keys/` folders are example and test code: left out, or shown but not graded with `--tests`.
- C: code that builds its own signatures on libsecp256k1's internal curve math (`secp256k1_ecmult`, point addition) is found, as in Mimblewimble chains. Copies of secp256k1-zkp are skipped like other bundled crypto libraries.
- Reports: with `--profile eu` the HTML, Markdown and text reports name the EU (ECCG ACM 3.0) profile; they said CNSA 2.0 before.
- The verified scan workflow and the Action point at v0.2.47.

## Verify the download

```
qshift verify checksums.txt.sig
```

