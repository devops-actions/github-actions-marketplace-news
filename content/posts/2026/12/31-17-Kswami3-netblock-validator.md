---
title: NetBlock Validator
date: 2026-12-31 17:57:21 +00:00
tags:
  - Kswami3
  - GitHub Actions
draft: false
repo: https://github.com/Kswami3/netblock-validator
marketplace: https://github.com/marketplace/actions/netblock-validator
version: v0.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  NetBlock Validator checks DNS blocklists, hosts files, and candidate lists for potential issues such as missing domains, duplicate entries, conflicting exceptions and rules that could block essential services. It automates validation tasks offline on Python 3.11+, with no runtime dependencies. The action provides a command-line interface, Python API, and GitHub Action, allowing users to validate their DNS blocklists before publishing an update.
---


Version updated for **https://github.com/Kswami3/netblock-validator** to version **v0.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/netblock-validator) to find the latest changes.

## Action Summary

NetBlock Validator checks DNS blocklists, hosts files, and candidate lists for potential issues such as missing domains, duplicate entries, conflicting exceptions and rules that could block essential services. It automates validation tasks offline on Python 3.11+, with no runtime dependencies. The action provides a command-line interface, Python API, and GitHub Action, allowing users to validate their DNS blocklists before publishing an update.

## What's Changed

NetBlock Validator 0.2.0 shows which duplicate rules an update adds, keeps or resolves. [Try the interactive example](https://kswami3.github.io/netblock-validator/?example=duplicates#demo) or [install from PyPI](https://pypi.org/project/netblock-validator/0.2.0/).

### What changed

- The CLI, Python API and GitHub Action compare extra copies of each normalized rule when a valid baseline is supplied. JSON reports include `duplicates_new`, `duplicates_existing` and `duplicates_resolved` under `comparison`. The counts include omitted warnings. Thanks to MakaBaka67 for [#5](https://github.com/Kswami3/netblock-validator/pull/5).
- The [hosts file workflow](https://github.com/Kswami3/netblock-validator/blob/main/examples/hosts-pull-request.yml) compares the proposed list with the file at the pull request’s base commit. Thanks to MarioZhang420 for [#4](https://github.com/Kswami3/netblock-validator/pull/4).

Strict mode still rejects warnings from either list. JSON consumers that enforce an exact set of fields should allow the three new counts.

### Install with Python 3.11 or newer

```sh
python -m pip install netblock-validator==0.2.0
```

### Use in GitHub Actions

After checkout and Python setup, supply paths relative to the workspace. This example pins the release commit.

```yaml
- uses: Kswami3/netblock-validator@010e134ad50442eeca423e77a904d225921e7393 # v0.2.0
  with:
    candidate: lists/hosts.txt
    baseline: lists/previous.txt
    max-removed: "10"
    strict: "true"
```

[Usage guide](https://github.com/Kswami3/netblock-validator/blob/v0.2.0/README.md) · [Changes since 0.1.0](https://github.com/Kswami3/netblock-validator/compare/v0.1.0...v0.2.0) · [License notices](https://github.com/Kswami3/netblock-validator/blob/v0.2.0/NOTICE.md)
