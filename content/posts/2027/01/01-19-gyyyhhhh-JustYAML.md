---
title: JustYAML Audit & Validate
date: 2027-01-01 19:07:24 +00:00
tags:
  - gyyyhhhh
  - GitHub Actions
draft: false
repo: https://github.com/gyyyhhhh/JustYAML
marketplace: https://github.com/marketplace/actions/justyaml-audit-validate
version: v0.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  JustYAML is a pure-Python YAML 1.2 Core parser, editor, and hazard auditor that performs byte-exact round-trip operations and avoids the pitfalls of PyYAML's `SafeLoader`. It significantly outperforms PyYAML in pure Python, catching and auditing 198 latent YAML 1.1 hazards across multiple open-source configurations.
---


Version updated for **https://github.com/gyyyhhhh/JustYAML** to version **v0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/justyaml-audit-validate) to find the latest changes.

## Action Summary

JustYAML is a pure-Python YAML 1.2 Core parser, editor, and hazard auditor that performs byte-exact round-trip operations and avoids the pitfalls of PyYAML's `SafeLoader`. It significantly outperforms PyYAML in pure Python, catching and auditing 198 latent YAML 1.1 hazards across multiple open-source configurations.

## What's Changed

## JustYAML `v0.1` — GitHub Marketplace Release

Pure-Python, zero-dependency **YAML 1.2 Core** parser, byte-exact round-trip editor, and 5-class YAML 1.1 hazard auditor (**402/402** `yaml-test-suite`, **100%** branch coverage, **8.3× faster** than PyYAML in pure Python).

### Use in GitHub Actions (zero setup, PR inline annotations)

```yaml
- uses: gyyyhhhh/JustYAML@v0.1
  with:
    paths: .github/workflows manifests
    mode: compat            # compat | audit | validate
    fail-on-findings: true  # syntax & duplicate-key errors always fail
```

### Use with pre-commit

```yaml
repos:
  - repo: https://github.com/gyyyhhhh/JustYAML
    rev: v0.1
    hooks:
      - id: justyaml-compat    # or justyaml-validate / justyaml-quote
```

### Install from PyPI & Try Live

```sh
pip install justyaml
```

- **PyPI**: https://pypi.org/project/justyaml/
- **Live WASM Playground (0 external requests)**: https://gyyyhhhh.github.io/JustYAML/
- **Offline Playground**: download `JustYAML.html` from the release assets below.
