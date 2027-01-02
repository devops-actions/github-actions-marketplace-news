---
title: "FCT-ForgeProof Verify"
date: 2027-01-02 01:40:01 +00:00
tags:
  - "FlyingCloudTech"
  - GitHub Actions
draft: false
repo: "https://github.com/FlyingCloudTech/fct-forgeproof-verify"
marketplace: "https://github.com/marketplace/actions/fct-forgeproof-verify"
version: "v1.0.0"
dependentsNumber: "?"
actionType: "Node"
nodeVersion: "24"
actionSummary: "The FCT-ForgeProof Verify GitHub Action checks a workspace file against a signed receipt from Forgeproof. It verifies the file digest, entry hash, signature, and pinned key. The action is designed to automate the verification process in workflows that produce files, ensuring they are correctly signed by trusted signers."
---


Version updated for **https://github.com/FlyingCloudTech/fct-forgeproof-verify** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/fct-forgeproof-verify) to find the latest changes.

## Action Summary

The FCT-ForgeProof Verify GitHub Action checks a workspace file against a signed receipt from Forgeproof. It verifies the file digest, entry hash, signature, and pinned key. The action is designed to automate the verification process in workflows that produce files, ensuring they are correctly signed by trusted signers.

## What's Changed

## Verify a build artifact

Check a file in your GitHub Actions workspace against a public [FCT-ForgeProof](https://forgeproof.flyingcloudtech.com/) receipt. The action compares the file digest, recomputes the entry hash and verifies the Ed25519 signature against the signing key you trust. Your file stays on the runner. The lookup sends the receipt ID and requires no API key.

### Add the verification step

Use a runner that supports Node.js 24. After the build creates your artifact, set all three inputs. Replace the example path and receipt ID with your own. Set `FORGEPROOF_SIGNER_PIN` to the lowercase SHA-256 digest of your trusted signer’s SPKI DER public key. Obtain that value independently of the receipt.

```yaml
- uses: FlyingCloudTech/fct-forgeproof-verify@0d5dc5761521641a8c5e053ed58dcc6ed0c5048b
  with:
    file: dist/artifact.zip
    receipt-id: "123"
    signer-spki-sha256: ${{ vars.FORGEPROOF_SIGNER_PIN }}
```

### Try the sample

[Open the proof lab](https://forgeproof.flyingcloudtech.com/first-proof.html) to see a one-byte change break the match. The [integration workflow](https://github.com/FlyingCloudTech/fct-forgeproof-verify/blob/0d5dc5761521641a8c5e053ed58dcc6ed0c5048b/.github/workflows/ci.yml) extracts the sample and checks it against [receipt #1017](https://forgeproof.flyingcloudtech.com/lookup?q=1017). [View the passing run](https://github.com/FlyingCloudTech/fct-forgeproof-verify/actions/runs/53039325610).

This action verifies one file and its signed record. It does not check earlier chain links or establish who wrote the file or where a model ran.
