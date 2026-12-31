---
title: mu action
date: 2026-12-31 18:05:39 +00:00
tags:
  - yu-icchi
  - GitHub Actions
draft: false
repo: https://github.com/yu-icchi/mu
marketplace: https://github.com/marketplace/actions/mu-action
version: mu/v0.0.15
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  mu is a GitHub Action that automates Terraform pull request management by planning, applying and tracking changes to projects based on file modifications in pull requests. It ensures that only relevant plans are generated and applied, while maintaining project locks and readable results through comments and commit statuses.
---


Version updated for **https://github.com/yu-icchi/mu** to version **mu/v0.0.15**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mu-action) to find the latest changes.

## Action Summary

mu is a GitHub Action that automates Terraform pull request management by planning, applying and tracking changes to projects based on file modifications in pull requests. It ensures that only relevant plans are generated and applied, while maintaining project locks and readable results through comments and commit statuses.

## What's Changed

Cancelling a run now stops Terraform properly, so that it can save the state and release the state lock. A few settings that never worked are now reported as mistakes, so read the next section before you upgrade. If you use `yu-icchi/mu@v0`, you already get this version.

## Before you upgrade

- **Write exact Terraform versions.** `terraform.version` and the input `default_terraform_version` must be an exact version such as `1.9.8`, or `latest`. Values such as `~> 1.9`, `1.9` or `v1.9.8` now make the whole configuration file invalid, so the other projects in it do not run either. Projects with such a version always failed before. (#55)
- **Update self-hosted runners** to version 2.327.1 or later. The GitHub actions that mu uses now run on Node.js 24. (#55)

## Plan and apply

- Add `.terraform.lock.hcl` to `plan.paths`, unless you use `**`. Patterns such as `**/*.tf` do not match it, so pull requests that only update providers are not planned. The examples in the README did not have it before. See [Path patterns](https://github.com/yu-icchi/mu/blob/v0.0.15/README.md#path-patterns). (#55)
- Runs no longer show the warning that `actions/upload-artifact` uses Node.js 20, which GitHub has removed. (#55)

## Bug fixes

- When a run is cancelled, mu stops Terraform and removes the in-progress label. Before, both were killed, which left the label and the state lock, and could lose changes to the state. GitHub ends a cancelled run after about 10 seconds, so both can still be left if Terraform needs longer to stop. (#55)
- When GitHub fails while mu locks a project, the lock is no longer left without a pull request. Before, every plan of the project failed with `This project is currently locked`, and `mu unlock` did not help. (#55)
- A Terraform version such as `~> 1.9` no longer crashes mu. (#55)

**Full changelog**: https://github.com/yu-icchi/mu/compare/v0.0.14...v0.0.15

