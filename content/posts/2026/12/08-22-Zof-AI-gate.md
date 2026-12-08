---
title: Zof release gate
date: 2026-12-08 22:38:16 +00:00
tags:
  - Zof-AI
  - GitHub Actions
draft: false
repo: https://github.com/Zof-AI/gate
marketplace: https://github.com/marketplace/actions/zof-release-gate
version: v1.3.0
dependentsNumber: "1"
actionType: Node
nodeVersion: 24
actionSummary: |
  The `@zof-ai/gate` GitHub Action automates the deployment gating process by integrating with the Zof Control Plane. It enables continuous integration pipelines to block deployments based on Zof's decision about whether a commit should proceed to a specific environment. The action supports both GitHub Actions and GitLab CI, allowing developers to integrate security checks directly into their workflows without needing additional secrets or complex configurations.
---


Version updated for **https://github.com/Zof-AI/gate** to version **v1.3.0**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/zof-release-gate) to find the latest changes.

## Action Summary

The `@zof-ai/gate` GitHub Action automates the deployment gating process by integrating with the Zof Control Plane. It enables continuous integration pipelines to block deployments based on Zof's decision about whether a commit should proceed to a specific environment. The action supports both GitHub Actions and GitLab CI, allowing developers to integrate security checks directly into their workflows without needing additional secrets or complex configurations.

## What's Changed

npm: `@zof-ai/gate@1.3.0` (with provenance)

Image: `ghcr.io/zof-ai/gate:1@sha256:f3070c027062b33f3cff6c177943f3b4e7cdd6ff8911884c40785db96e6d1db6`

```sh
cosign verify ghcr.io/zof-ai/gate@sha256:f3070c027062b33f3cff6c177943f3b4e7cdd6ff8911884c40785db96e6d1db6 \
  --certificate-identity https://github.com/Zof-AI/gate/.github/workflows/release.yml@refs/heads/main \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com
gh attestation verify oci://ghcr.io/zof-ai/gate@sha256:f3070c027062b33f3cff6c177943f3b4e7cdd6ff8911884c40785db96e6d1db6 --repo Zof-AI/gate
npm audit signatures
```

GitLab component: `$CI_SERVER_FQDN/zof-ai/gate/zof-gate@1.3.0`

Image: `ghcr.io/zof-ai/gate:1.3.0@sha256:f3070c027062b33f3cff6c177943f3b4e7cdd6ff8911884c40785db96e6d1db6`

Template `templates/zof-gate.yml`: SHA-256 `672e4d42e8130f3cdb658fa924789083c924ec971ebad699585126f1cc90fa84`, `integrity: sha256-Zy5NQugTDzzbZY+pJHiQg8kk7JceutaZWFEm8cyQ+oQ=`

The protected moving Action alias is pending owner promotion after artifact and Catalog verification. Use the immutable version tag until then.

