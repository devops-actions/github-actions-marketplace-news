---
title: qshift PQC scan
date: 2027-01-01 03:01:22 +00:00
tags:
  - qshiftlabs
  - GitHub Actions
draft: false
repo: https://github.com/qshiftlabs/qshift
marketplace: https://github.com/marketplace/actions/qshift-pqc-scan
version: v0.2.70
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **Post-quantum readiness scanner by QShift Labs. `qshift` identifies and grades cryptographic vulnerabilities in code, providing fixes and reports to help organizations adopt post-quantum security solutions. It supports multiple programming languages and offers features like HTML reports, automatic fixes with pull request support, and a comprehensive open-source tracker and top websites analysis.**
---


Version updated for **https://github.com/qshiftlabs/qshift** to version **v0.2.70**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/qshift-pqc-scan) to find the latest changes.

## Action Summary

**Post-quantum readiness scanner by QShift Labs. `qshift` identifies and grades cryptographic vulnerabilities in code, providing fixes and reports to help organizations adopt post-quantum security solutions. It supports multiple programming languages and offers features like HTML reports, automatic fixes with pull request support, and a comprehensive open-source tracker and top websites analysis.**

## What's Changed

## What is new

- **NIST's new transition dates.** On 30 December 2026 NIST published transition timelines that replace the dates of SP 800-131A and NIST IR 8547. qshift and its deadline list now use them: elliptic curves under 384 bits (P-256, Ed25519) are deprecated now and disallowed for new signatures and key establishment after 2027; RSA, finite-field Diffie-Hellman and P-384 or larger curves are deprecated after 2028; quantum-vulnerable public-key cryptography is planned to be disallowed after 2032. `qshift deadlines` and the HTML report show these four steps instead of the old 2030 and 2035 ones.
- Findings for P-256 and Ed25519 keys and certificates now say that NIST deprecated these curves and disallows them for new use after 2027.
- The `nist` grading profile is now named after what it checks, NIST FIPS 203, 204 and 205. What counts as ready did not change.
- The fix advice for DSA SSH keys no longer suggests Ed25519, and the advice for other classic SSH keys names the composite post-quantum keys of OpenSSH 10.6 and newer.
- **Better names in findings and the CBOM** (reported by the qnsqy-cbom ranking, thank you): a certificate signed with MD2 or MD4 with RSA is named MD2-RSA or MD4-RSA and gets the weak signature finding (it was named "0"), a certificate with a DSA key is named DSA with its size, and MD2 and MD4 hashes are named as such in Java, PHP, C, Dart, Swift, Erlang, Python and settings files (they were named "MD5/SHA-1").
- `qshift deadlines` no longer lists a CNSA 2.0 or NIST date twice.

No grade changes on our 54 baseline repositories.

## Verify

```
qshift verify checksums.txt.sig
```

