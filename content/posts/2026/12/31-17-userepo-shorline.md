---
title: Shorline PQC scan
date: 2026-12-31 17:42:44 +00:00
tags:
  - userepo
  - GitHub Actions
draft: false
repo: https://github.com/userepo/shorline
marketplace: https://github.com/marketplace/actions/shorline-pqc-scan
version: v0.4.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action scans Java source files and Maven/Gradle build files for cryptographic vulnerabilities and lists the vulnerable libraries, generating a CycloneDX CBOM. It detects weak algorithms like MD5, RSA-2048, and retired TLS versions, helping developers ensure their projects are secure against quantum attacks. The action is accurate but may not cover all cases due to limitations in its algorithm detection capabilities.
---


Version updated for **https://github.com/userepo/shorline** to version **v0.4.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/shorline-pqc-scan) to find the latest changes.

## Action Summary

This GitHub Action scans Java source files and Maven/Gradle build files for cryptographic vulnerabilities and lists the vulnerable libraries, generating a CycloneDX CBOM. It detects weak algorithms like MD5, RSA-2048, and retired TLS versions, helping developers ensure their projects are secure against quantum attacks. The action is accurate but may not cover all cases due to limitations in its algorithm detection capabilities.

## What's Changed

Shorline 0.4.0 finds quantum-vulnerable cryptography in Java code, lists the crypto libraries that Maven and Gradle builds declare, and writes a CycloneDX CBOM and a SARIF file.

## What changed

- **Deeply nested code:** a Java file with hundreds of blocks nested in one another, each reading a name, could hold up a scan for many seconds. A file with 400 such blocks is now read in under a second, with the same results.
- **Algorithm parameters:** `AlgorithmParameters.getInstance(name)` and `AlgorithmParameterGenerator.getInstance(name)` were not reported. Shorline now finds both, with the size a generator is given: `init(1024)` after `getInstance("DH")` is `DH-1024`, which is `weak-now`. The name `OAEP` means RSA there, and is `quantum-vulnerable`.
- **Named parameter sets:** `new NamedParameterSpec(name)` was not reported. It is now a finding of its own, or it names what the generator it is given to makes: `XDH` becomes `X25519`, and `ML-KEM` becomes `ML-KEM-1024`. The constants, such as `NamedParameterSpec.X25519`, are still not read.
- **BouncyCastle curve tables:** Shorline now finds a curve looked up by name in `X962NamedCurves`, `TeleTrusTNamedCurves`, `ANSSINamedCurves`, `GMNamedCurves`, `ECGOST3410NamedCurves` and `ECGOST3410NamedCurveTable`, or with `ECUtil.getNamedCurveByName`. Each is `quantum-vulnerable`, with its curve where the code shows it.
- **More BouncyCastle classes:** Shorline now finds `ElGamalKeyPairGenerator`, which is `quantum-vulnerable`, the key wraps `AESWrapEngine` and `AESWrapPadEngine`, which are `fine`, and the modes `CFBBlockCipher` and `OFBBlockCipher`, which take the verdict of their cipher. `new CFBBlockCipher(new DESEngine(), 8)` was `DES` at the engine, and is `DES-CFB` at the mode. It also finds `SM3Digest` and `SM4Engine`, which are `unknown`.
- **SRP and J-PAKE:** Shorline now finds these ways to agree a key from a password, which are `quantum-vulnerable`: BouncyCastle's `SRP6Client`, `SRP6Server`, `SRP6VerifierGenerator`, `JPAKEParticipant` and `ECJPAKEParticipant`. In SARIF they have rules of their own: `quantum-vulnerable/srp`, `quantum-vulnerable/j-pake` and `quantum-vulnerable/ec-j-pake`. A call that names one, such as `KeyAgreement.getInstance("SRP")`, was `unknown` and is now `quantum-vulnerable`. A constant whose value is `J-PAKE` or `EC-J-PAKE` is found too and, like every constant, fails no gate. One that says only `SRP`, which can mean other things, is not found.
- **Classes nested in others:** Shorline now finds three factories of BouncyCastle's FIPS library: `FipsRSA.KeyWrapOperatorFactory` and `FipsEC.DHAgreementFactory`, which are `quantum-vulnerable`, and `FipsAES.KeyWrapOperatorFactory`, which is `fine`. It also finds the provider digests `Keccak.Digest256` and `Blake2b.Blake2b256`, which are `unknown`.
- **Comments in class names:** `new org.bouncycastle./* x */crypto.engines.AESEngine()`, with a comment between the parts of the name, was not reported. It now is.
- **SLH-DSA parameter sets:** a name such as `SLH-DSA-SHA2-128s` was `unknown`. It is now `fine`, with its parameter set and its security level in the CBOM.
- **Gates and baselines:** the new alerts can fail a build with `--fail-on` that passed before. To a baseline from 0.3 they are new uses, and so is one that gains a name, such as a generator that is now `X25519`, or a weak cipher that is now reported with its mode, such as `DES-CFB`. A call that names SRP or J-PAKE counts as a use whose verdict got worse. Look at what the gate reports, then write the baseline again.
- **Library:** `shorline-core` adds `Parameters::parameter_set`, for a parameter set whose name is more than a number, and the families `Algorithm::Srp`, `Algorithm::JPake` and `Algorithm::EcJPake`.

## Downloads

| System | Archive |
|---|---|
| Linux, x86-64 | `shorline-0.4.0-x86_64-unknown-linux-musl.tar.gz` |
| Linux, ARM64 | `shorline-0.4.0-aarch64-unknown-linux-musl.tar.gz` |
| macOS, Apple silicon | `shorline-0.4.0-aarch64-apple-darwin.tar.gz` |
| Windows, x86-64 | `shorline-0.4.0-x86_64-pc-windows-msvc.zip` |

The Linux programs are static and run on any distribution.

The programs themselves are not signed. macOS may refuse to start one downloaded with a browser: allow it under System Settings > Privacy & Security, or run `xattr -d com.apple.quarantine shorline` in its directory. Windows may warn before its first start.

Each archive has a build attestation, a signed record of the workflow and the tag it was built from. To check it with the GitHub CLI:

```
gh attestation verify <archive> --repo userepo/shorline --signer-workflow userepo/shorline/.github/workflows/release.yml --source-ref refs/tags/v0.4.0
```

SHA-256 checksums, also in `SHA256SUMS`:

```
b3f3725d63adfe47951ce3d55d10fe3389004f3bfa3d0ab36445b393f51b1a56  shorline-0.4.0-aarch64-apple-darwin.tar.gz
dc8e96ff16b9a17f8f343107edf45b260750a801653953bedf1d89ecd25a1dc5  shorline-0.4.0-aarch64-unknown-linux-musl.tar.gz
aa8ce4d4fcd015839aa2bf0e75eee9d345e592febf25c425cc9b1de4a64bd311  shorline-0.4.0-x86_64-pc-windows-msvc.zip
50d91c328d50c379e7f2b87555bb507b8e46e35e68910bbd65ae4905ff2d79e4  shorline-0.4.0-x86_64-unknown-linux-musl.tar.gz
```

