---
title: NEXUSENA commit checks
date: 2026-12-31 02:03:08 +00:00
tags:
  - senanurcetin
  - GitHub Actions
draft: false
repo: https://github.com/senanurcetin/nexusena-devops-intelligence
marketplace: https://github.com/marketplace/actions/nexusena-commit-checks
version: v0.6.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action integrates with the public GitHub API to check the status of pull requests and commit checks for a specific commit SHA, providing detailed information about each check's outcome in a structured format. It can be used by open-source maintainers to monitor the health of their projects' workflows and identify any issues that may affect their deployments or code quality.
---


Version updated for **https://github.com/senanurcetin/nexusena-devops-intelligence** to version **v0.6.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/nexusena-commit-checks) to find the latest changes.

## Action Summary

This GitHub Action integrates with the public GitHub API to check the status of pull requests and commit checks for a specific commit SHA, providing detailed information about each check's outcome in a structured format. It can be used by open-source maintainers to monitor the health of their projects' workflows and identify any issues that may affect their deployments or code quality.

## What's Changed

## NEXUSENA DevOps Intelligence 0.6.0

NEXUS is now **NEXUSENA** in the GitHub Action, the CLI, the self-hosted setup and the container image.

**New and fixed**
- `npm run review:report -- owner/name` writes a review report for a public repository as JSON, Markdown and print-ready HTML. It reads anonymously, with at most 18 requests, and is not a security audit (#228, #229).
- A pending check or status no longer gets the advice for a failed one (#230).
- Next.js 16.5.3 and lucide-react 1.94.0 (#234).

**What you need to change**
- **Workflows:** use `senanurcetin/nexusena-devops-intelligence@v0.6.0`. GitHub redirects old web and git addresses after a repository rename, but not `uses:` lines, so workflows that name `senanurcetin/nexus-devops-intelligence` fail until you change them.
- **JSON consumers:** schema ids now start with `nexusena.`, for example `nexusena.devops.commit-checks/v1`. Update code that compares the old id.
- **CLI:** the command is `nexusena-commit-checks`.
- **Settings:** they are now `NEXUSENA_*`. Settings that installed services use are still read under their `NEXUS_*` name when the new one is not set.
- **Self-hosted with Compose:** the service is now `nexusena`. Run `docker compose down` with the old checkout before you update, because the old container holds port 3000.

**Container image**
- `docker pull ghcr.io/senanurcetin/nexusena-devops-intelligence:0.6.0`. The release-image workflow publishes it from this release for linux/amd64 and linux/arm64, scanned, with SBOM, provenance and attestation. There is no `latest` tag.
- The `0.4.0` and `0.5.0` images stay at `ghcr.io/senanurcetin/nexus-devops-intelligence`.

**Evidence**
- CI is green on the pull request for this release.
- Local full suite: 623 tests, 0 fail.

Full changelog: [CHANGELOG.md](https://github.com/senanurcetin/nexusena-devops-intelligence/blob/v0.6.0/CHANGELOG.md)

