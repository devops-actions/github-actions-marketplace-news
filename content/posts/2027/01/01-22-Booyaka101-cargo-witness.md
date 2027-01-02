---
title: "cargo-witness"
date: 2027-01-01 22:47:08 +00:00
tags:
  - "Booyaka101"
  - GitHub Actions
draft: false
repo: "https://github.com/Booyaka101/cargo-witness"
marketplace: "https://github.com/marketplace/actions/cargo-witness"
version: "v1.8.0"
dependentsNumber: "0"
actionType: "Node"
nodeVersion: "24"
actionSummary: "The GitHub Action `cargo-witness` automates the verification of crate artifacts from crates.io by comparing them against their precise git commits. It helps detect supply-chain attacks, such as the \"Build.rs Injected\" attack, where malicious code is embedded in published crates without appearing in the repository. The action ensures developers can verify that the artifact they build matches what was reviewed on GitHub, thereby enhancing security and trust in Rust package ecosystems."
---


Version updated for **https://github.com/Booyaka101/cargo-witness** to version **v1.8.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cargo-witness) to find the latest changes.

## Action Summary

The GitHub Action `cargo-witness` automates the verification of crate artifacts from crates.io by comparing them against their precise git commits. It helps detect supply-chain attacks, such as the "Build.rs Injected" attack, where malicious code is embedded in published crates without appearing in the repository. The action ensures developers can verify that the artifact they build matches what was reviewed on GitHub, thereby enhancing security and trust in Rust package ecosystems.

## What's Changed

## Added

- Trusted Publishing downgrade, repo-change, and GitLab OIDC parity (`TRUSTPUB_DOWNGRADE`, `TRUSTPUB_REPO_CHANGED`, high severity). `src/fetcher.js` normalizes `trustpub_data` across `provider`/`category` and `repository`/`project_path` (`run_id`/`job_id`) aliases, resolves both GitHub and GitLab attested repository URLs, and performs a cached, non-fatal crate-level history lookup (`GET /api/v1/crates/<name>`) against the most recent prior non-yanked Trusted Publishing release. Surfaced across `--scan`, `--ci`, `--diff`, `--report`, SARIF, and Action summaries.
- Multi-commit PR base-ref diffing (`--base <ref>` and `base-ref` Action input). Replaces `--ci`'s hardcoded `git diff HEAD~1` line loop with full `parseCargoLockText` set comparison against `git show <baseRef>:<lockPath>`, fixing `pendingName` context pairing, handling parallel versions cleanly, and returning all registry packages when `Cargo.lock` did not exist at `baseRef`. The Action resolves `base-ref` from input, `github.event.pull_request.base.sha` (`GITHUB_EVENT_PATH`), `origin/${GITHUB_BASE_REF}`, or `HEAD~1`.
- Exact `Cargo.lock` SARIF locations and `partialFingerprints`. `src/sarif.js` maps each `(name, version)` to its `[[package]]` block `region: { startLine, endLine }` (falling back to `{ startLine: 1 }`) and attaches deterministic `partialFingerprints.primaryLocationLineHash` (`sha256(ruleId:name@version:file)`).
- Regression tests across 10 suites (207 assertions) covering Dockerfile Node alignment, `config.userAgent` version sync, GitLab OIDC and downgrade/repo-change detection, cached/non-fatal history lookup, multi-commit git fixtures with `--base` and `resolveBaseRef`, and parallel-version SARIF line/fingerprint output.

## Fixed

- Upgraded both stages in `Dockerfile` from `node:20-slim` to `node:22-slim`, matching `package.json` `engines.node` and avoiding `better-sqlite3@13` exit-139 segfaults on Node 20.
- Read `userAgent` version dynamically from `package.json` in `src/config.js` instead of hardcoding `cargo-witness/1.5`, fixed the stale native-bundle comment in `src/action.js`, and rebuilt `dist/action.js` with `ncc 0.45.1`.

