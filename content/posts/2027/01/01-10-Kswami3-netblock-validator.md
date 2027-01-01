---
title: NetBlock Validator
date: 2027-01-01 10:34:48 +00:00
tags:
  - Kswami3
  - GitHub Actions
draft: false
repo: https://github.com/Kswami3/netblock-validator
marketplace: https://github.com/marketplace/actions/netblock-validator
version: v0.2.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action, NetBlock Validator, automates DNS blocklist validation tasks in Python. It checks local files or standard input for missing domains, duplicate entries, conflicting exceptions, and rules that could block essential services. The action runs offline with no runtime dependencies and can be used via command line, Python API, or GitHub Actions.
---


Version updated for **https://github.com/Kswami3/netblock-validator** to version **v0.2.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/netblock-validator) to find the latest changes.

## Action Summary

This GitHub Action, NetBlock Validator, automates DNS blocklist validation tasks in Python. It checks local files or standard input for missing domains, duplicate entries, conflicting exceptions, and rules that could block essential services. The action runs offline with no runtime dependencies and can be used via command line, Python API, or GitHub Actions.

## What's Changed

NetBlock Validator 0.2.1 rejects block and exception rules that cover an entire wildcard namespace on the Public Suffix List. The CLI, Python API, GitHub Action and [browser demo](https://kswami3.github.io/netblock-validator/#demo) use the same protection. Explicit exceptions in the suffix list and valid hosts below matched suffixes remain supported.

### Upgrading

If a comparison stops because the baseline contains an overly broad rule, validate each revision separately and review the change. Keep removal limits in place when comparing against a corrected baseline. JSON schema 1 and CLI exit codes are unchanged.

```sh
python -m pip install netblock-validator==0.2.1
```

After checkout and Python 3.11+ setup, pin the Action to this release commit.

```yaml
- uses: Kswami3/netblock-validator@685f985c507ae282f0463c2509ffe395361b2616 # v0.2.1
  with:
    candidate: lists/hosts.txt
    baseline: lists/previous.txt
    max-removed: "10"
    strict: "true"
```

### Contributor updates

- Export one row of counts with the [standalone CSV example](https://github.com/Kswami3/netblock-validator/blob/v0.2.1/examples/report_to_csv.py). Thanks to PhysBY for [#16](https://github.com/Kswami3/netblock-validator/pull/16).
- Review duplicate changes and removals with the [walkthrough](https://github.com/Kswami3/netblock-validator/blob/v0.2.1/examples/duplicates-walkthrough.md). Thanks to 4104182 for [#14](https://github.com/Kswami3/netblock-validator/pull/14) and [#15](https://github.com/Kswami3/netblock-validator/pull/15), and Murtuza-Chawala for [#13](https://github.com/Kswami3/netblock-validator/pull/13).

[PyPI](https://pypi.org/project/netblock-validator/0.2.1/) · [Changes since 0.2.0](https://github.com/Kswami3/netblock-validator/compare/v0.2.0...v0.2.1) · [License notices](https://github.com/Kswami3/netblock-validator/blob/v0.2.1/NOTICE.md)
