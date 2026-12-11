---
title: DRIFT Release Gate & Test Integrity
date: 2026-12-11 07:11:43 +00:00
tags:
  - rad-ox
  - GitHub Actions
draft: false
repo: https://github.com/rad-ox/drift
marketplace: https://github.com/marketplace/actions/drift-release-gate-test-integrity
version: v0.15.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  DRIFT Assurance automates the verification of contract adherence by comparing test evidence with approved TOML behavior contracts. It ensures that changes to tests do not break existing functionality, providing a gate against AI-driven code modifications. This helps maintain the integrity and correctness of software releases.
---


Version updated for **https://github.com/rad-ox/drift** to version **v0.15.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/drift-release-gate-test-integrity) to find the latest changes.

## Action Summary

DRIFT Assurance automates the verification of contract adherence by comparing test evidence with approved TOML behavior contracts. It ensures that changes to tests do not break existing functionality, providing a gate against AI-driven code modifications. This helps maintain the integrity and correctness of software releases.

## What's Changed

Release **v0.15.0** of **DRIFT Assurance** (`rad-ox/drift`) — a release gate that binds runtime test evidence to owner-approved `0.3` behaviour contracts.

The CLI remains `drift`. DRIFT Assurance is distinct from Pact's Drift, the [provider API drift checker announced May 22, 2026](https://docs.pact.io/blog/2026/05/22/pact-open-source-update-may-2026).

### Highlights & CLI

- Add `durability-recovery@1` opt-in 0.3 profile, `drift.recovery@1` (09 BLACKOUT), and MIT adapter `scripts/drift_blackout.py` with 13 Ed25519 vectors and V↔MIT parity (TCB 0).
- Add `drift.conservation@1` (15 CONSERVE): Free/MIT sealed-receipt verification, Pro `drift pact equalize` finite-multiset receipts, and Enterprise `sweep --flow --pacts` fleet audit (TCB 0).
- Add `drift.effect@1` (07 WITNESS) and offline MIT adapter `scripts/drift_witness.py` with 16 Ed25519 vectors and V↔MIT `--evidence-in` parity (TCB 0).
- Add Pro incident antigens (`drift recall record --incident`, redaction, expiry, stale anchors) and Enterprise `drift stats --marginal-value` advisory ablation report (27 IMMUNE, TCB 0).
- Add opt-in `[andon]` role token bucket in Pro `drift plan --staffing` (`drift/impact/andon.v`, `cmd/drift/staffing.v`, `scripts/proof_events.py`, TCB 0).
- Add `drift.tombstone@1` (29 TOMBSTONE) and offline MIT adapter `scripts/drift_tombstone.py` with 14 Ed25519 vectors and V↔MIT `--evidence-in` parity (TCB 0).
- Add opt-in Pro pre-reveal PREDICT (`scripts/drift_predict.py`, server-side reveal gate in `drift_ui_deck`, out-of-band `[cases.*]` draft handoff to `drift`, TCB 0).
- Add GLANCE compact delta card in `drift-ask-ui` (Web Deck + WPF, partial groups) and opt-in Pro WebAuthn ES256 step-up via MIT `scripts/drift_webauthn.py` (TCB 0).
- Add `drift.challenge@1` (02 DARKMATTER) and MIT adapter `scripts/drift_challenge.py` with 17 offline vectors and V↔MIT `--evidence-in` parity (0 core TCB bytes).
- Add exact per-contract gate failure attribution and 5-line terminal summaries to `drift stats --calibrate` without blaming multi-target bystanders.
- Add Free `drift diff <A> <B> --behavior`, desktop option clarity with per-card `[alt-request]`, and Enterprise `drift stats --calibrate` with 1-line Seal wave forecast.

### Polyglot Bridges & CI Ecosystem

- Add Free opt-in 0.3 profile `symmetry-matrix@1` (03 SYMMETRY, TCB 0) and 5-bridge A16/A17/A19 conformance matrices with distinct A18 golden control.

### Open Verifier, Proofs & Supply Chain

- Add Free open evidence/1 envelope with drift.gate@1 and countergreen.replay@1 parity, --evidence-in/--evidence-out on drift gate and drift_verify.py.
- Harden release gates: Free redteam in `free-check`, Py3.11/manifest/npm/cargo/contracts in `release-preflight`, field-alias & slice-literal `-gc none` guard, README contract sync, V harness smoke.

### Quick Install & Zero-Binary CI

```bash
# Install native CLI + bridges + agent skill (Linux / macOS)
curl -fsSLO https://github.com/rad-ox/drift/releases/download/v0.15.0/SHA256SUMS
curl -fsSLO https://github.com/rad-ox/drift/releases/download/v0.15.0/drift-0.15.0-linux-x64.tar.gz
sha256sum --ignore-missing -c SHA256SUMS
```

```yaml
- uses: rad-ox/drift@827c059bbb9b05c187272f62af65d3959c609296  # v0.15.0
  with:
    contracts: .drift/contracts
    events: .drift-work/events
```

### Cryptographic Supply-Chain Verification

Every release archive is accompanied by `SHA256SUMS`, detached **OpenSSH** signatures (`SHA256SUMS.sig` against `release/RELEASE_SIGNERS`), **SLSA v1.0** provenance (`*.slsa.intoto.jsonl`), **Sigstore Cosign** keyless bundles (`*.sigstore.json`), and **TUF** update metadata:

```bash
cosign verify-blob \
  --bundle drift-0.15.0-linux-x64.tar.gz.sigstore.json \
  --certificate-identity-regexp 'https://github.com/rad-ox/.*' \
  --certificate-oidc-issuer 'https://token.actions.githubusercontent.com' \
  drift-0.15.0-linux-x64.tar.gz
```

