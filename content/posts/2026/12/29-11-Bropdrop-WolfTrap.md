---
title: WolfTrap — Offline CI Trust Review
date: 2026-12-29 11:04:25 +00:00
tags:
  - Bropdrop
  - GitHub Actions
draft: false
repo: https://github.com/Bropdrop/WolfTrap
marketplace: https://github.com/marketplace/actions/wolftrap-offline-ci-trust-review
version: v0.5.3
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  WolfTrap is a GitHub Action that performs offline CI trust reviews to detect potential security vulnerabilities and unauthorized access in GitHub Actions workflows and Dockerfile configurations. It offers an offline read-only inspector for various agent skills and scripts, including Go, with built-in detectors for conditional permission callbacks, subprocess launches, proxy-before-pinned-dial transport orderings, and more.
---


Version updated for **https://github.com/Bropdrop/WolfTrap** to version **v0.5.3**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/wolftrap-offline-ci-trust-review) to find the latest changes.

## Action Summary

WolfTrap is a GitHub Action that performs offline CI trust reviews to detect potential security vulnerabilities and unauthorized access in GitHub Actions workflows and Dockerfile configurations. It offers an offline read-only inspector for various agent skills and scripts, including Go, with built-in detectors for conditional permission callbacks, subprocess launches, proxy-before-pinned-dial transport orderings, and more.

## What's Changed

WolfTrap v0.5.3 is a public, offline defensive-security research beta from Governable Intelligence. The Canadian wolf is our unofficial mascot. **No FBI affiliation or endorsement is claimed.**

### What's included
- Read-only review of bounded GitHub Actions, Dockerfile, JavaScript/TypeScript agent, protected-effect and prompt-document trust boundaries.
- Synthetic authority-funnel experiments with host-owned grants, agent swarms, tenant/origin/scope binding, revocation, replay and independent effect-ledger checks.
- Offline GitDoor/ARTEX-informed research fixtures, identity-telemetry correlations, inert prompt/tool-output tests, mutation controls and tamper-aware evidence replay.
- Documented positive controls, known misses, false-positive lookalikes and fail-closed inconclusive outcomes.

### Qualification and provenance
- **Release source:** merge commit `15d8df6ac3228999294c5d37284e826c53e1b86f`; tree `96a138019a8fab121057a7cdf9c4110537e4046f`.
- **Qualified PR #7 head:** `b226d925e20dd4bdff9a05b787d013eb4d06650f`; same source tree.
- **306/306 tests** passed locally and under the hosted, isolated Linux qualification. PR #7's two exact-head workflows passed, as did four reported post-merge workflows.
- The hosted qualification ZIP's published SHA-256 digest was independently checked: `cd3840db8f38ac9146677ced45bb88e6347b95e6393a3a79793f6ef1d3b3a087`.
- Installation from a locally built `wolftrap-0.5.3` wheel and a synthetic authority-challenge smoke replay passed.

### Important limits
- **STATIC REVIEW SIGNAL** is not a confirmed vulnerability. **SYNTHETICALLY VERIFIED** means only that specified offline fixtures passed.
- Live ARTEX detection, real-world attacker attribution, deployment effectiveness and genuine Ground Truth runtime conformance remain **NOT TESTED**.
- The FBI technique inventory has 43 entries: 29 synthetic abstractions and 14 unmodeled entries. No operational coverage is claimed.
- No proprietary Ground Truth, HERCULES or MobiPute code is intentionally bundled. Exact-blob comparisons and static screens found no matches in the reviewed scope; modified derivatives and undisclosed sources cannot be exhaustively ruled out.
- Run only against repositories and systems you own or are authorized to inspect. No external attack or production execution is part of this release.

### Reproduce locally
```bash
git clone https://github.com/GovernableIntelligence/WolfTrap.git
cd WolfTrap
git checkout v0.5.3
python3 -m pip install -e '.[build-scan]'
wolftrap challenge-authority-funnel --output-dir /tmp/wolftrap-authority-demo
wolftrap verify-authority-funnel --evidence-dir /tmp/wolftrap-authority-demo
```

Read [the evaluation demo](https://github.com/GovernableIntelligence/WolfTrap/blob/15d8df6ac3228999294c5d37284e826c53e1b86f/docs/evaluation-demo.md), [evidence guide](https://github.com/GovernableIntelligence/WolfTrap/blob/15d8df6ac3228999294c5d37284e826c53e1b86f/docs/evidence-guide.md) and [responsible disclosure policy](https://github.com/GovernableIntelligence/WolfTrap/blob/15d8df6ac3228999294c5d37284e826c53e1b86f/SECURITY.md). Apache-2.0 licensed.
