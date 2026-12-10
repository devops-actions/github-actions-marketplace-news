---
title: NEXUS commit checks
date: 2026-12-10 14:53:02 +00:00
tags:
  - senanurcetin
  - GitHub Actions
draft: false
repo: https://github.com/senanurcetin/nexus-devops-intelligence
marketplace: https://github.com/marketplace/actions/nexus-commit-checks
version: v0.3.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The Nexus DevOps Intelligence GitHub Action automatically extracts and summarizes the check/status records of a specific commit in GitHub Actions workflows, providing detailed information about failing, pending, and passing checks. It simplifies monitoring and ensures visibility into the state of code quality and compliance within a project by retrieving and displaying relevant data without modifying or writing to the repository. The action uses the GitHub API for read-only access, ensuring it is safe and efficient for integration into workflows.
---


Version updated for **https://github.com/senanurcetin/nexus-devops-intelligence** to version **v0.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/nexus-commit-checks) to find the latest changes.

## Action Summary

The Nexus DevOps Intelligence GitHub Action automatically extracts and summarizes the check/status records of a specific commit in GitHub Actions workflows, providing detailed information about failing, pending, and passing checks. It simplifies monitoring and ensures visibility into the state of code quality and compliance within a project by retrieving and displaying relevant data without modifying or writing to the repository. The action uses the GitHub API for read-only access, ensuring it is safe and efficient for integration into workflows.

## What's Changed

Second release of the **NEXUS Commit Checks** Action and CLI.

## Changes

- **Action:** the job summary now says when GitHub returned a truncated sample of check runs or commit statuses, so the counts are not read as complete (#171).
- **CLI:** `--help` / `-h` prints usage and the exit codes, and `--version` prints the package version. Both exit `0` without contacting GitHub (#170).

## Upgrade

```yaml
- uses: senanurcetin/nexus-devops-intelligence@v0.3.0
```

No inputs or outputs changed. Workflows pinned to `@v0.2.0` keep working.

## Scope

As in 0.2.0, this release covers the GitHub Action and the `nexus-commit-checks` CLI only. The self-hosted dashboard and Docker setup are not part of this release.
