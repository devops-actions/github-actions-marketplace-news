---
title: local-deploy over SSH
date: 2026-12-31 18:54:01 +00:00
tags:
  - geneowak
  - GitHub Actions
draft: false
repo: https://github.com/geneowak/local-deploy
marketplace: https://github.com/marketplace/actions/local-deploy-over-ssh
version: v0.1.0-beta.3
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The `local-deploy` GitHub Action automates zero-downtime Docker deployments to a server using SSH. It builds your app's image locally and deploys it directly to the server, ensuring no downtime during the deployment process. The action handles tasks such as building images, setting up SSL certificates, managing multiple sites on one server, and blue-green releases.
---


Version updated for **https://github.com/geneowak/local-deploy** to version **v0.1.0-beta.3**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/local-deploy-over-ssh) to find the latest changes.

## Action Summary

The `local-deploy` GitHub Action automates zero-downtime Docker deployments to a server using SSH. It builds your app's image locally and deploys it directly to the server, ensuring no downtime during the deployment process. The action handles tasks such as building images, setting up SSL certificates, managing multiple sites on one server, and blue-green releases.

## What's Changed

## Changelog
### Features
* 4ed1cabb05f05a2c9aa9038c31ea5a7e9b2af33b: feat(action): prepare the Action for the GitHub Marketplace (@geneowak)
### Documentation
* 37173f061e88d5a06223795ecc1442613ed4ab42: docs: prepare v0.1.0-beta.3 (@geneowak)

**Verify** the download: `sha256sum --ignore-missing -c checksums.txt`, and its signature with
`cosign verify-blob --bundle checksums.txt.sigstore.json --certificate-identity https://github.com/geneowak/local-deploy/.github/workflows/release.yml@refs/tags/v0.1.0-beta.3 --certificate-oidc-issuer https://token.actions.githubusercontent.com checksums.txt`.

**Image**: `ghcr.io/geneowak/local-deploy:v0.1.0-beta.3`. **GitHub Action**: `uses: geneowak/local-deploy@v0.1.0-beta.3`.


