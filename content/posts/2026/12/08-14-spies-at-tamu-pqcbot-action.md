---
title: pqcbot post-quantum TLS check
date: 2026-12-08 14:34:39 +00:00
tags:
  - spies-at-tamu
  - GitHub Actions
draft: false
repo: https://github.com/spies-at-tamu/pqcbot-action
marketplace: https://github.com/marketplace/actions/pqcbot-post-quantum-tls-check
version: v0.3.5
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action checks your website's TLS configuration for two critical issues: P-256 CA distrust and the availability of the X25519MLKEM768 post-quantum key exchange. It automates daily scans and ensures that your website is secure against these vulnerabilities, writing results to the job summary and failing the job if any issues are found.
---


Version updated for **https://github.com/spies-at-tamu/pqcbot-action** to version **v0.3.5**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pqcbot-post-quantum-tls-check) to find the latest changes.

## Action Summary

This GitHub Action checks your website's TLS configuration for two critical issues: P-256 CA distrust and the availability of the X25519MLKEM768 post-quantum key exchange. It automates daily scans and ensures that your website is secure against these vulnerabilities, writing results to the job summary and failing the job if any issues are found.

## What's Changed

Runs pqcbot 0.3.5. The job summary now ends with a note that a post-quantum key exchange protects traffic recorded today, while the certificates are still signed with classical keys (RSA or ECDSA) because no public CA issues post-quantum certificates yet. The P-256 warning and this action's description now say that Chrome plans to stop trusting P-256 CAs on 15 March 2027, as Google's announcement puts it.

```yaml
- uses: spies-at-tamu/pqcbot-action@v0.3.5
  with:
    hosts: example.com www.example.com
```

Full notes: https://github.com/spies-at-tamu/pqcbot/releases/tag/v0.3.5
