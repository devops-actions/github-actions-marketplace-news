---
title: "KPF-432 Multi-Basis PQC Shield & CIRG Audit"
date: 2027-01-01 23:54:54 +00:00
tags:
  - "OMNISAVALON"
  - GitHub Actions
draft: false
repo: "https://github.com/OMNISAVALON/kpf432-pqc-shield"
marketplace: "https://github.com/marketplace/actions/kpf-432-multi-basis-pqc-shield-cirg-audit"
version: "v2.0.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "This GitHub Action checks the security of TLS certificates and infrastructure components to ensure they are compliant with modern cryptographic standards, specifically focusing on the adoption of Quantum Post-Quantum Cryptography (PQC) keys. It scans source code, dependencies, and configurations to detect issues such as classical-only quantum-exposed keys or lattice monoculture risks. The action also scans infrastructure for potential vulnerabilities related to ECDSA P-256 certificates and OpenSSL/Nginx parameters that could be at risk due to Google Chrome's March 15, 2027 CA distrust. It provides reports in CycloneDX CBOM format, SARIF 2.1.0 format, README SVG badges, and Markdown compliance certificates."
---


Version updated for **https://github.com/OMNISAVALON/kpf432-pqc-shield** to version **v2.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/kpf-432-multi-basis-pqc-shield-cirg-audit) to find the latest changes.

## Action Summary

This GitHub Action checks the security of TLS certificates and infrastructure components to ensure they are compliant with modern cryptographic standards, specifically focusing on the adoption of Quantum Post-Quantum Cryptography (PQC) keys. It scans source code, dependencies, and configurations to detect issues such as classical-only quantum-exposed keys or lattice monoculture risks. The action also scans infrastructure for potential vulnerabilities related to ECDSA P-256 certificates and OpenSSL/Nginx parameters that could be at risk due to Google Chrome's March 15, 2027 CA distrust. It provides reports in CycloneDX CBOM format, SARIF 2.1.0 format, README SVG badges, and Markdown compliance certificates.

## What's Changed

## QGate PQ (Powered by KPF-432) `v2.0.0`

- Zero-dependency Chrome **March 15, 2027** ECDSA P-256 CA-chain & TLS 1.3 `X25519MLKEM768` gate (`qgate-pq` / `kpf432-shield` CLI).
- Updated GitHub Action (`action.yml`) with `chrome_mar2027_ready` output and `$GITHUB_STEP_SUMMARY` reporting.
- Added `KPF-PROV-ATTR-STRIP` provenance integrity check and SSOT version congruence across plugin, demo HTML, `zenodo.json`, and `CITATION.cff`.
- Backward compatibility: `v1.1.0`–`v1.4.0` and rolling `@v1` remain untouched.

Verify locally:
```bash
python3 -B kpf432_shield.py --self-test
```

