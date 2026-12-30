---
title: Rujoo learning-equity gate
date: 2026-12-30 10:41:12 +00:00
tags:
  - sharifalmahmodi
  - GitHub Actions
draft: false
repo: https://github.com/sharifalmahmodi/rujoo-learn
marketplace: https://github.com/marketplace/actions/rujoo-learning-equity-gate
version: v0.8.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Rujoo Learn is a learning management system designed to help students catch up on their education after being out of school. It uses an innovative algorithm (RUJOO) to maximize retention and mastery, taking into account the uncertainty of when a student will return. The system automates session planning, device allocation, and diagnostic testing for students who are re-entering the learning process.
---


Version updated for **https://github.com/sharifalmahmodi/rujoo-learn** to version **v0.8.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rujoo-learning-equity-gate) to find the latest changes.

## Action Summary

Rujoo Learn is a learning management system designed to help students catch up on their education after being out of school. It uses an innovative algorithm (RUJOO) to maximize retention and mastery, taking into account the uncertainty of when a student will return. The system automates session planning, device allocation, and diagnostic testing for students who are re-entering the learning process.

## What's Changed

## Duplicate JSON keys refused at every text door

On 0.7.0, duplicate JSON keys silently resolved last-wins at the server, gate, pack, curriculum and model doors. Measured: server 4/4 silent, gate 3/3 PASS, pack 3/3 imported, and curriculum+model rewritten.

0.8.0 adds strict JSON parsing that refuses duplicate keys and NaN/Infinity by name at every text door: HTTP 400 with zero writes on the server, CLI exit 3. Controls are unchanged, 47 tests pass, and headline metrics were not re-run.

Evidence: `scripts/duplicate_key_benchmark.py`, `docs/duplicate-key.json`, `docs/screenshots/10-duplicate-key.png`.
