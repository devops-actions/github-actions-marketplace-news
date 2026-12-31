---
title: DRIFT Release Gate & Test Integrity
date: 2026-12-31 10:36:35 +00:00
tags:
  - rad-ox
  - GitHub Actions
draft: false
repo: https://github.com/rad-ox/drift
marketplace: https://github.com/marketplace/actions/drift-release-gate-test-integrity
version: v0.19.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **DRIFT Assurance** automates the verification of test contracts, preventing code changes that weaken or delete assertions, ensuring that CI builds are reliable. It complements branch protection and provides a secure environment for AI agents to develop and validate their behavior without compromising project integrity.
---


Version updated for **https://github.com/rad-ox/drift** to version **v0.19.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/drift-release-gate-test-integrity) to find the latest changes.

## Action Summary

**DRIFT Assurance** automates the verification of test contracts, preventing code changes that weaken or delete assertions, ensuring that CI builds are reliable. It complements branch protection and provides a secure environment for AI agents to develop and validate their behavior without compromising project integrity.

## What's Changed

Release **v0.19.0** of **DRIFT Assurance** (`rad-ox/drift`) — a release gate that binds runtime test evidence to owner-approved `0.3` behaviour contracts.

The CLI remains `drift`. DRIFT Assurance is distinct from Pact's Drift, the [provider API drift checker announced May 22, 2026](https://docs.pact.io/blog/2026/05/22/pact-open-source-update-may-2026).

### Highlights & CLI

- `drift recall` notes can be marked `superseded`, `historical` or `unknown`; current notes always rank first (Pro).
- `drift impact` and `drift plan` text shows at most 20 ordinary contracts and counts the rest; contracts that stop work are always listed first.
- `drift review --base` reports a renamed state value as `when.shifted`, and shows where the cases of a removed, split or renamed contract went.
- Replace the README Quick Start and CI recipe with one runnable path, tested exactly as published; name the refresh command when committed `.plans` are stale; `drift start` ignores `.drift-work/`.
- Fix out-of-memory crash in `drift review --base` on large contract sets with dense read/write sharing.
- Fix memory growth per request in `drift mcp` and per traced line in `drift record`.

### Polyglot Bridges & CI Ecosystem

- `drift start <name> --harness pytest|vitest|node|go` writes a draft contract and a runnable test stub; without the flag it uses the runner found in the project, if any.
- Move `drift review --base` (with `--delta`, `--as md`) and `drift gate --as junit` to DRIFT Free; test selection, impact and wave plan stay in Pro.
- Fix `d.check` in the Python and JS bridges on profiles with `ptr` (all bundled ones): passing tests now reach `verified` instead of staying `bound`. Contracts do not change.

### Open Verifier, Proofs & Supply Chain

- Remove base-tests replay: `verifier/drift_base_replay.py` and the `test:` and `require-baseline:` inputs of the GitHub Action. To run your base tests on PR code, use Countergreen (`cg check`).

### Quick Install & Zero-Binary CI

```bash
# Install native CLI + bridges + agent skill (Linux / macOS)
curl -fsSLO https://github.com/rad-ox/drift/releases/download/v0.19.0/SHA256SUMS
curl -fsSLO https://github.com/rad-ox/drift/releases/download/v0.19.0/drift-0.19.0-linux-x64.tar.gz
sha256sum --ignore-missing -c SHA256SUMS
```

```yaml
- uses: rad-ox/drift@621f1ed7385278316c29ef526624ba2c8033ecde  # v0.19.0
  with:
    contracts: .drift/contracts
    events: .drift-work/events
```

### Cryptographic Supply-Chain Verification

Every release archive is accompanied by `SHA256SUMS`, detached **OpenSSH** signatures (`SHA256SUMS.sig` against `release/RELEASE_SIGNERS`), **SLSA v1.0** provenance (`*.slsa.intoto.jsonl`), **Sigstore Cosign** keyless bundles (`*.sigstore.json`), and **TUF** update metadata:

```bash
cosign verify-blob \
  --bundle drift-0.19.0-linux-x64.tar.gz.sigstore.json \
  --certificate-identity-regexp 'https://github.com/rad-ox/.*' \
  --certificate-oidc-issuer 'https://token.actions.githubusercontent.com' \
  drift-0.19.0-linux-x64.tar.gz
```

