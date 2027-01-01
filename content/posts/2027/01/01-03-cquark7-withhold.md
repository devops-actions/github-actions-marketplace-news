---
title: withhold secret & env gate
date: 2027-01-01 03:20:01 +00:00
tags:
  - cquark7
  - GitHub Actions
draft: false
repo: https://github.com/cquark7/withhold
marketplace: https://github.com/marketplace/actions/withhold-secret-env-gate
version: v0.2.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The withhold action securely manages sensitive information by storing secrets in a secret store and declaring them in a configuration file, ensuring that they are never exposed on disk or in the logs of child processes. It prevents the leakage of API keys and provides guarantees for limited functionality and security measures.
---


Version updated for **https://github.com/cquark7/withhold** to version **v0.2.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/withhold-secret-env-gate) to find the latest changes.

## Action Summary

The withhold action securely manages sensitive information by storing secrets in a secret store and declaring them in a configuration file, ensuring that they are never exposed on disk or in the logs of child processes. It prevents the leakage of API keys and provides guarantees for limited functionality and security measures.

## What's Changed

## What's new

- **Unified CLI and repo trust (`withhold.toml`):** Preview, import, or scaffold
  with `withhold init` (`--dry-run`, `--all-profiles`, `--wipe`, `--trust`);
  manage secrets with `withhold set` / `withhold unset` and in-memory imports or
  copies with `withhold setup` (`--from -`, `--from-store`); inspect and validate
  with `withhold status` / `withhold check`; and approve security-sensitive repo
  config with `withhold trust` (readable `+`/`-`/`~` diffs and CI `--fingerprint`
  approval). Supports macOS/Linux/Windows keychain, local vault, 1Password, and
  OpenBao, and every `--json` output includes `"schema": 1`.
- **Clean-room runs and credential-swapping proxy (`withhold run`):** Run
  offline with `--fake` / `-p test`, preview offline with `--dry-run --json`, or
  run live. Secrets with `allow_hosts` are proxied through a per-run local
  broker: throwaway placeholders, buffered AWS SigV4 re-signing, host/method/path
  rules, optional TTY approval, IMDS/loopback-rebind protection,
  `strict_egress`/`allow_egress`, and value-free JSONL audit logs. Other secrets
  are injected with streaming scrubbing; `type = "file"` secrets materialize
  as ephemeral `0600` files. Use `--proxy-only` for zero-raw-secret agent runs,
  `--no-proxy` to inject all live secrets (unless `strict_egress` is enabled), or
  `--shared` for zero-TOML keys. When no live secret is injected into the child
  (for example, all proxied), stdout/stderr stay attached to the real TTY and
  preserve terminal metadata for coding harnesses and TUIs.
- **MCP protection and policy parity (`withhold mcp`):** Rescue keys from repo
  and editor MCP configs into a store; rotate with `mcp set`, add hosts with
  `mcp allow`, inspect with `mcp status`, and run through the broker with
  `allow_hosts`, `allow_methods`, `allow_paths`, `placeholder`, `strict_egress`,
  and `allow_egress` (`mcp remove` unwraps cleanly by default).
- **Offline scanning, diagnostics, and Git hooks:** Bundled Betterleaks v2.0.3
  in `withhold scan` (files, stdin, `--staged`, `--git`, read-only `--home`,
  JSON and SARIF 2.1.0), offline `withhold doctor` health/store checks, and
  reversible `withhold hook` pre-commit checks.
- **Cross-platform onboarding:** Homebrew on macOS/Linux
  (`brew install cquark7/tap/withhold`, with bash/zsh/fish completions),
  checksum-verified `install.sh`/`install.ps1` with optional Sigstore
  provenance, prebuilt archives, or `go install`.

[Full changelog](https://github.com/cquark7/withhold/compare/v0.1.4...v0.2.0) · [Install and verify](https://github.com/cquark7/withhold/blob/v0.2.0/docs/usage.md#installation) · [Usage guide](https://github.com/cquark7/withhold/blob/v0.2.0/docs/usage.md) · [Behavior contract](https://github.com/cquark7/withhold/blob/v0.2.0/CONTRACTS.md)

