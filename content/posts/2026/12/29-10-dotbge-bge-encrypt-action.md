---
title: DotBGE File Encryption
date: 2026-12-29 10:05:14 +00:00
tags:
  - dotbge
  - GitHub Actions
draft: false
repo: https://github.com/dotbge/bge-encrypt-action
marketplace: https://github.com/marketplace/actions/dotbge-file-encryption
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates the encryption of CI build artifacts using a public `.bgekey`, providing zero private keys and passphrases in GitHub Secrets. It uses the official `bge` CLI to encrypt files or folders, verifying SHA-256 digests, recipient Key ID, and container framing before uploading the encrypted artifact. The action supports macOS, iOS/Android, and the `bge` CLI on macOS and Linux for decryption.
---


Version updated for **https://github.com/dotbge/bge-encrypt-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/dotbge-file-encryption) to find the latest changes.

## Action Summary

This GitHub Action automates the encryption of CI build artifacts using a public `.bgekey`, providing zero private keys and passphrases in GitHub Secrets. It uses the official `bge` CLI to encrypt files or folders, verifying SHA-256 digests, recipient Key ID, and container framing before uploading the encrypted artifact. The action supports macOS, iOS/Android, and the `bge` CLI on macOS and Linux for decryption.

## What's Changed

Initial release of **DotBGE File Encryption** (`dotbge/bge-encrypt-action@v1`).

### Highlights
- **Public-key-first CI artifact encryption:** Commit only a public `.bgekey` identity card (or pass it via Repository Variable) and pin `recipient-id` — zero private keys or passphrases in GitHub Secrets.
- **Supply-chain verified CLI install:** Downloads official `bge` v0.2.1 binaries for Linux `x86_64`, Linux `aarch64`, and macOS Universal with pinned SHA-256 verification (or remote `SHA256SUMS` for custom versions `>= 0.2.0`).
- **Pre-upload verification:** Runs inline `bge encrypt --verify` plus standalone `bge verify --expect-recipient-id` before outputting `output-path`, `key-id`, `verified`, `sha256`, and `result-json`.
- **Flexible modes:** Single file, folder archive (`archive: 'true'`, hides internal filenames), multi-file archive, structured folder mirror, password mode (`BGE_PASSPHRASE` env only), and `install-only: 'true'`.
- **Security guardrails:** Zero `${{ inputs.* }}` shell interpolation, rejects any `PRIVATE KEY` input, and uses an isolated ephemeral `BGE_HOME`.
