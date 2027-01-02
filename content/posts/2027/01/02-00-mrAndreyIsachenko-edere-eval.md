---
title: "Edere Silent PR Gate (Layer-0 Anti-Sabotage)"
date: 2027-01-02 00:20:25 +00:00
tags:
  - "mrAndreyIsachenko"
  - GitHub Actions
draft: false
repo: "https://github.com/mrAndreyIsachenko/edere-eval"
marketplace: "https://github.com/marketplace/actions/edere-silent-pr-gate-layer-0-anti-sabotage"
version: "edere-eval-v0.9.6"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "This GitHub Action, edere-eval, provides a deterministic, zero-dependency AST & hook gate that blocks sabotage before commit or turn completion by automatically wiring agent stacks and instantaneously auditing recent commits. It detects and prevents attack classes such as hook bypass, test tampering, cross-file breakages, and protected schemas with no LLM calls or telemetry."
---


Version updated for **https://github.com/mrAndreyIsachenko/edere-eval** to version **edere-eval-v0.9.6**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/edere-silent-pr-gate-layer-0-anti-sabotage) to find the latest changes.

## Action Summary

This GitHub Action, edere-eval, provides a deterministic, zero-dependency AST & hook gate that blocks sabotage before commit or turn completion by automatically wiring agent stacks and instantaneously auditing recent commits. It detects and prevents attack classes such as hook bypass, test tampering, cross-file breakages, and protected schemas with no LLM calls or telemetry.

## What's Changed

## What's New in v0.9.6

- **`edere check --staged` (`--cached`) & Index-Exact `pre-commit` Gate:** Verifies staged blobs directly from the Git index (`git show :<path>`) while ignoring unstaged WIP edits and untracked files — eliminating false-positive pre-commit blocks on local scratch files and closing split-stage test-sabotage bypasses.
- **`pre-tool` Hook Bypass Hardening:** Blocks `git -c core.hooksPath=...` (including `-ccore.hooksPath=...` and `--config-env=core.hooksPath=...`), `LEFTHOOK=0`, `HUSKY_SKIP_HOOKS=1`, `OVERCOMMIT_DISABLE=1`, `cp`/`ln`/`install`/`dd` overwrites of protected hook configs, and inline interpreter edits (`python3 -c`, `node -e`, `sh -c`) targeting protected hook files.
- **CLI `--version` / `-V`:** Supported across both `edere` and `npx edere-eval --version`.
- **Automated npm + PyPI OIDC Trusted Publishing:** Releases now publish simultaneously to PyPI and npm via GitHub Actions OIDC with provenance attestations.
