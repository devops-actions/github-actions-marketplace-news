---
title: LeakPulse Secret Scan
date: 2026-12-05 22:24:38 +00:00
tags:
  - stackpulse-lab
  - GitHub Actions
draft: false
repo: https://github.com/stackpulse-lab/leakpulse
marketplace: https://github.com/marketplace/actions/leakpulse-secret-scan
version: v0.5.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  LeakPulse is a zero-dependency secret scanner that performs static checks on worktrees, staged changes, and commit history to detect secrets like `ghp_…`, `sk-…`, private keys, and high-entropy tokens before they leave your laptop. It only scans locally without联网 or uploading data, making it safe for offline audits. The tool is available as a PyPI package and can be used with `pip` or `pipx`.
---


Version updated for **https://github.com/stackpulse-lab/leakpulse** to version **v0.5.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/leakpulse-secret-scan) to find the latest changes.

## Action Summary

LeakPulse is a zero-dependency secret scanner that performs static checks on worktrees, staged changes, and commit history to detect secrets like `ghp_…`, `sk-…`, private keys, and high-entropy tokens before they leave your laptop. It only scans locally without联网 or uploading data, making it safe for offline audits. The tool is available as a PyPI package and can be used with `pip` or `pipx`.

## What's Changed

## LeakPulse v0.5.1 — GitHub Actions Marketplace metadata

This is a metadata-only patch release. The scanner behaviour is identical to
v0.5.0; the release exists so the GitHub Action can be listed on the
Marketplace without changing any detection or reporting logic.

### Changed

- `action.yml`: `description` trimmed to **97 characters** (Marketplace limit
  is 125); `branding` remains `shield` / `purple`, both in GitHub's allowed set.
- `docs/marketplace.md`: listing copy (name, short description, category
  `Security`, tags, full page body) plus the pre-flight checklist and the one
  manual step — a maintainer must tick
  “Publish this Action to the GitHub Marketplace” on this release page.
  The REST API cannot perform that action, so no claim of “listed” is made here.
- README (zh/en): short “在线服务 / Paid support” entry at the top pointing at
  the fixed-scope CI-secrets + cron-health delivery package; the scanner itself
  stays MIT, zero-dependency and offline.

### Verification

- `python3 run_tests.py` → **122 tests OK**.
- `leakpulse scan . --history 0 --fail-on high` → 0 findings (44 files).
- Clean venv `pip install --no-index` of the wheel → `leakpulse version` = `0.5.1`.
- sdist contains `action.yml`, `docs/marketplace.md`, `docs/distribution.md`.

### Assets

| Asset | SHA-256 |
| --- | --- |
| `leakpulse-0.5.1-py3-none-any.whl` | `fedf4bb81d41caae8672140f5a108c2a7e3a21223c06ac08158feed3fd94e842` |
| `leakpulse-0.5.1.tar.gz` | `9b9e62b824ad9c011f9d8233727523aa4f36d6891ff88799fcf6584835847918` |

MIT licensed. Install: `pip install leakpulse`.
