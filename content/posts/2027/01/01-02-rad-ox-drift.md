---
title: DRIFT Release Gate & Test Integrity
date: 2027-01-01 02:51:00 +00:00
tags:
  - rad-ox
  - GitHub Actions
draft: false
repo: https://github.com/rad-ox/drift
marketplace: https://github.com/marketplace/actions/drift-release-gate-test-integrity
version: v0.20.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action, `rad-ox/drift`, ensures that your code changes are verified against behavior contracts. It prevents AI agents from passing CI by weakening or deleting assertions. By integrating with popular testing frameworks and using a combination of standard library features, it provides a robust security measure to protect your application's integrity during development.
---


Version updated for **https://github.com/rad-ox/drift** to version **v0.20.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/drift-release-gate-test-integrity) to find the latest changes.

## Action Summary

This GitHub Action, `rad-ox/drift`, ensures that your code changes are verified against behavior contracts. It prevents AI agents from passing CI by weakening or deleting assertions. By integrating with popular testing frameworks and using a combination of standard library features, it provides a robust security measure to protect your application's integrity during development.

## What's Changed

Release **v0.20.0** of **DRIFT Assurance** (`rad-ox/drift`) — a release gate that binds runtime test evidence to owner-approved `0.3` behaviour contracts.

The CLI remains `drift`. DRIFT Assurance is distinct from Pact's Drift, the [provider API drift checker announced May 22, 2026](https://docs.pact.io/blog/2026/05/22/pact-open-source-update-may-2026).

### Highlights & CLI

- `drift review --base --delta` is faster on many changed contracts: it skips the overlap analysis it does not print, with the same output.
- `drift review --base --delta --as text` prints a shift digest: contracts to read first, areas, advisory `wide`, `growing`, `label_only_when`.
- `drift sweep` text and Markdown print one line per cause for unowned imports, import cycles and incomplete partitions; JSON unchanged.
- Add `drift fmt --dedupe` (Free): drops case values that repeat an exact invariant; digests and approvals stay.
- Add `drift migrate` (Free): preview, then all-or-nothing schema migration; `[approval]` is never rewritten, no step ships yet (DR-E002; conformance 282).
- `check` warns on `at = ["deferred"]`; `gate` names cases `--at` skips; `status` explains retired 0.2 configs; `doctor` warns on a version pin mismatch; local `review` is logged (DR-E002).
- `drift review --base`: a profile edit reaches only the contracts that use it; `--delta` JSON prints `impact` once and lists no `code` or `via` in wave groups.
- Add the `ui-surface@1` starter profile; `drift sweep` suggests a base profile (`extends`) when 3+ profiles repeat predicates; skill examples now pass `drift check`.

### Quick Install & Zero-Binary CI

```bash
# Install native CLI + bridges + agent skill (Linux / macOS)
curl -fsSLO https://github.com/rad-ox/drift/releases/download/v0.20.0/SHA256SUMS
curl -fsSLO https://github.com/rad-ox/drift/releases/download/v0.20.0/drift-0.20.0-linux-x64.tar.gz
sha256sum --ignore-missing -c SHA256SUMS
```

```yaml
- uses: rad-ox/drift@3778d65df20178b339b32b4e345bc688e3422941  # v0.20.0
  with:
    contracts: .drift/contracts
    events: .drift-work/events
```

### Cryptographic Supply-Chain Verification

Every release archive is accompanied by `SHA256SUMS`, detached **OpenSSH** signatures (`SHA256SUMS.sig` against `release/RELEASE_SIGNERS`), **SLSA v1.0** provenance (`*.slsa.intoto.jsonl`), **Sigstore Cosign** keyless bundles (`*.sigstore.json`), and **TUF** update metadata:

```bash
cosign verify-blob \
  --bundle drift-0.20.0-linux-x64.tar.gz.sigstore.json \
  --certificate-identity-regexp 'https://github.com/rad-ox/.*' \
  --certificate-oidc-issuer 'https://token.actions.githubusercontent.com' \
  drift-0.20.0-linux-x64.tar.gz
```

