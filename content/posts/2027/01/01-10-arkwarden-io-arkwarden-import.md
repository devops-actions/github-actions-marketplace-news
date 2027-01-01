---
title: ArkWarden Import
date: 2027-01-01 10:04:59 +00:00
tags:
  - arkwarden-io
  - GitHub Actions
draft: false
repo: https://github.com/arkwarden-io/arkwarden-import
marketplace: https://github.com/marketplace/actions/arkwarden-import
version: v0.1.5
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This GitHub Action automates the process of generating Terraform configuration for infrastructure that already exists. It lists resources, writes `import` blocks, and ensures the generated configuration is checked with no changes before outputting a set of roots. The action supports AWS, Azure, and Google Cloud, using Terraform or OpenTofu, and provides features like cleaning code, checking integrity, and auditing for drift.
---


Version updated for **https://github.com/arkwarden-io/arkwarden-import** to version **v0.1.5**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/arkwarden-import) to find the latest changes.

## Action Summary

This GitHub Action automates the process of generating Terraform configuration for infrastructure that already exists. It lists resources, writes `import` blocks, and ensures the generated configuration is checked with no changes before outputting a set of roots. The action supports AWS, Azure, and Google Cloud, using Terraform or OpenTofu, and provides features like cleaning code, checking integrity, and auditing for drift.

## What's Changed

## What's Changed
* docs: name v0.1.4 in the examples, record its sandbox runs, and set the next development version by @IgnatG in https://github.com/arkwarden-io/arkwarden-import/pull/304
* ci: run the split threshold end-to-end test, and fail when an AWS test has no shard by @IgnatG in https://github.com/arkwarden-io/arkwarden-import/pull/305
* docs: show the black and white logo in the README and make the Marketplace badge black by @IgnatG in https://github.com/arkwarden-io/arkwarden-import/pull/309
* docs: say that the site's clean-plan table counts the runs of 27 December too by @IgnatG in https://github.com/arkwarden-io/arkwarden-import/pull/311
* ci: build releases with GoReleaser 2.20.7 by @IgnatG in https://github.com/arkwarden-io/arkwarden-import/pull/312
* fix: find more secrets in URLs and bind the Azure template's image to its release by @IgnatG in https://github.com/arkwarden-io/arkwarden-import/pull/314
* fix: ignore Terraform and scanner files already in the output folder by @IgnatG in https://github.com/arkwarden-io/arkwarden-import/pull/315
* fix(action): wait as long as Cloud asks when it is busy and match its size limits by @IgnatG in https://github.com/arkwarden-io/arkwarden-import/pull/316
* build(deps): update 80 Go modules to their newest releases at least 7 days old by @github-actions[bot] in https://github.com/arkwarden-io/arkwarden-import/pull/308
* feat: check which virtual machines are open to everyone with --check-public-access by @IgnatG in https://github.com/arkwarden-io/arkwarden-import/pull/313
* feat(aws): import backup plan selections and Data Lifecycle Manager policies by @IgnatG in https://github.com/arkwarden-io/arkwarden-import/pull/320
* fix(aws): leave out Elastic IP addresses an AWS service manages, and cover backup plans and lifecycle policies in the sandbox by @IgnatG in https://github.com/arkwarden-io/arkwarden-import/pull/323


**Full Changelog**: https://github.com/arkwarden-io/arkwarden-import/compare/v0.1.4...v0.1.5

## Install

Each cloud has its own archives and image: `aws`, `azure` or `google`. The command inside is `arkwarden-import` in all of them.

```sh
curl -fsSL https://raw.githubusercontent.com/arkwarden-io/arkwarden-import/main/install.sh | ARKWARDEN_IMPORT_CLOUD=aws ARKWARDEN_IMPORT_VERSION=v0.1.5 sh
docker pull ghcr.io/arkwarden-io/arkwarden-import:v0.1.5-aws
go install -tags minimal,aws github.com/arkwarden-io/arkwarden-import@v0.1.5
```

The install script verifies the release's signature with cosign, which cloud shells don't include: see [Install](https://arkwarden-io.github.io/arkwarden-import/install/) for how to add it there, and for the other ways to install.

## Verify

The checksum file and the container images are signed with cosign, keyless, by the release workflow on `main`:

```sh
cosign verify-blob \
  --certificate-identity "https://github.com/arkwarden-io/arkwarden-import/.github/workflows/release.yml@refs/heads/main" \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com \
  --certificate-github-workflow-sha 68fea463f64f9b4981106e4ab31b8b4f6de039cc6ebc33b91af16931628a9182 \
  --bundle arkwarden-import_0.1.5_SHA256SUMS.sigstore.json arkwarden-import_0.1.5_SHA256SUMS
archive=arkwarden-import_0.1.5_aws_linux_amd64.tar.gz
awk -v f="$archive" '$2 == f' arkwarden-import_0.1.5_SHA256SUMS > "$archive.sha256"
sha256sum --check --strict "$archive.sha256"

cosign verify ghcr.io/arkwarden-io/arkwarden-import:v0.1.5-aws \
  --certificate-identity "https://github.com/arkwarden-io/arkwarden-import/.github/workflows/release.yml@refs/heads/main" \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com \
  --certificate-github-workflow-sha 68fea463f64f9b4981106e4ab31b8b4f6de039cc6ebc33b91af16931628a9182
```


