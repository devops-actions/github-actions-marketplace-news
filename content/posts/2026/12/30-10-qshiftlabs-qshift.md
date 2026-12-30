---
title: qshift PQC scan
date: 2026-12-30 10:20:08 +00:00
tags:
  - qshiftlabs
  - GitHub Actions
draft: false
repo: https://github.com/qshiftlabs/qshift
marketplace: https://github.com/marketplace/actions/qshift-pqc-scan
version: v0.2.68
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The GitHub Action `qshift` automates the detection of quantum-vulnerable and weak cryptography in codebases. It provides a one-file HTML report with a grade, next steps, findings by kind, and rewrites common SSL/TLS configurations to use post-quantum key exchange methods. The action supports multiple programming languages and frameworks, including Python, JavaScript/TypeScript, Java/Kotlin, Go, C#, C/C++, Rust, PHP, etc., making it a versatile tool for securing code against quantum attacks.
---


Version updated for **https://github.com/qshiftlabs/qshift** to version **v0.2.68**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/qshift-pqc-scan) to find the latest changes.

## Action Summary

The GitHub Action `qshift` automates the detection of quantum-vulnerable and weak cryptography in codebases. It provides a one-file HTML report with a grade, next steps, findings by kind, and rewrites common SSL/TLS configurations to use post-quantum key exchange methods. The action supports multiple programming languages and frameworks, including Python, JavaScript/TypeScript, Java/Kotlin, Go, C#, C/C++, Rust, PHP, etc., making it a versatile tool for securing code against quantum attacks.

## What's Changed

## What is new

- **Zig**: the scanner reads Zig code that uses the standard library (`std.crypto`): Ed25519, ECDSA and X25519, MD5 and SHA-1, ML-KEM and ML-DSA, and the fine-to-keep ciphers and hashes for the CBOM.
- **Renamed imports are followed**: Java static imports, Kotlin `import ... as`, C# and C++ `using X = ...`, and renames in JavaScript `import` and `require`.
- **C projects that include the crypto library through their own header** are recognized, so keys and hashes in those files are no longer missed.
- **More settings files**: lighttpd, Traefik and Envoy TLS settings (also in YAML and TOML files of their own), VPN settings of a saved Cisco IOS or ASA configuration, and old TLS versions in an iOS or macOS `Info.plist`.
- **New building blocks**: FROST, ristretto255, OPAQUE and OPRF, SPAKE2, RSA blind signatures and libsignal, in the languages where they are used.
- New rules:
  - C: ML-KEM and ML-DSA named by their OpenSSL, BoringSSL or AWS-LC number (`NID_MLKEM1024`), LMS and XMSS from Botan and wolfCrypt, Nettle, and MD5, SHA-1 and old TLS with Qt.
  - Java and Kotlin: SLH-DSA and Falcon through JCA, ML-KEM and ML-DSA keys made without a size in the name, keys in the Android key store, certificate and CMS signers of Bouncy Castle, cryptography-kotlin, KotlinCrypto and Krypto.
  - JavaScript: ML-KEM, ML-DSA and SLH-DSA with Node crypto, ML-KEM and ML-DSA with WebCrypto, RSA encryption with Node crypto, TLS groups and SHA-1 signatures in Node `tls` options, hash-wasm and blueimp-md5.
  - C#: SLH-DSA in .NET 10, development keys of IdentityServer and OpenIddict, data protection keys wrapped with a certificate.
  - Python: Falcon and SLH-DSA from liboqs-python, fastecdsa.
  - Ruby: SLH-DSA with OpenSSL 3.5.
  - Rust: the fips203 and fips204 crates, sodiumoxide.
  - One-time codes (TOTP, HOTP) with SHA-1 are listed as a note, not as a weakness.
- SSH server check: the hybrid post-quantum host keys of OpenSSH 10.6 and 10.7 (`ssh-mldsa44-ed25519`, `ssh-mldsa87-p384`) count as post-quantum, so such a server no longer gets the finding about classic host keys.
- The CBOM lists more crypto that is fine to keep: PSA Crypto, Windows CNG, Botan, Bouncy Castle ChaCha20, the Android key store, WebCrypto AES and PyNaCl.
- The CBOM says at which stage it was made (source code, container image or running server), and with `--subject-type`, `--subject-id`, `--subject-name` and `--subject-version` what it describes, as the PKI Consortium's CBOM profiles ask.
- A post-quantum name that is only printed or used as a label no longer counts as use in C, Java, Lua, Ruby and Rust.
- JavaScript and TypeScript files named like `x.integration-test.ts` or `x.e2e-spec.ts` count as test code.
- Results on a third public test set, proofstein, are in the README.
- The verified scan workflow, the Action and the GitLab template point at v0.2.68.

A scan can show more findings than before, because more code and settings are recognized. In our comparison over the 252 tracked projects no grade changed.

## Verify

```
qshift verify checksums.txt.sig
```

