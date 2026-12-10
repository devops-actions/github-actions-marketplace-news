---
title: qshift PQC scan
date: 2026-12-10 07:22:06 +00:00
tags:
  - qshiftlabs
  - GitHub Actions
draft: false
repo: https://github.com/qshiftlabs/qshift
marketplace: https://github.com/marketplace/actions/qshift-pqc-scan
version: v0.2.27
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  `qshift` is a post-quantum readiness scanner developed by QShift Labs. It automates the detection of quantum-vulnerable or weak cryptography in your code, provides recommendations on how to replace it, and grades the results against CNSA 2.0 standards. The action generates reports with findings, next steps, and JSON, SARIF, and CycloneDX CBOM outputs, which can be used for audits or customer communication. It supports multiple programming languages and server configurations, including Python, JavaScript/TypeScript, Java/Kotlin, Go, C#, C/C++, Rust, PHP, Ruby, Swift, Kubernetes manifests, and CI workflows.
---


Version updated for **https://github.com/qshiftlabs/qshift** to version **v0.2.27**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/qshift-pqc-scan) to find the latest changes.

## Action Summary

`qshift` is a post-quantum readiness scanner developed by QShift Labs. It automates the detection of quantum-vulnerable or weak cryptography in your code, provides recommendations on how to replace it, and grades the results against CNSA 2.0 standards. The action generates reports with findings, next steps, and JSON, SARIF, and CycloneDX CBOM outputs, which can be used for audits or customer communication. It supports multiple programming languages and server configurations, including Python, JavaScript/TypeScript, Java/Kotlin, Go, C#, C/C++, Rust, PHP, Ruby, Swift, Kubernetes manifests, and CI workflows.

## What's Changed

## What is new

- Python rules for secp256k1 signing: `electrum_ecc` (ECPrivkey, ecdsa_sign, schnorr_sign), `coincurve`, `eth_keys` and `secp256k1-py` (`py-secp256k1`), `eth_account` (`Account.from_key`, `sign_transaction`, `sign_message`, `recover_*`; `py-eth-account`) and the python-ecdsa package (`SigningKey`, `VerifyingKey`; `py-ecdsa-package`). Electrum and web3.py showed no quantum-vulnerable findings before.
- The verified scan workflow and the Action point at v0.2.27.

## Verify the download

```
qshift verify checksums.txt.sig
```

