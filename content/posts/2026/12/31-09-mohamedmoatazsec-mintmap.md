---
title: MintMap for Django
date: 2026-12-31 09:39:50 +00:00
tags:
  - mohamedmoatazsec
  - GitHub Actions
draft: false
repo: https://github.com/mohamedmoatazsec/mintmap
marketplace: https://github.com/marketplace/actions/mintmap-for-django
version: v0.6.0a3
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  MintMap is a CI action that helps developers identify potential security vulnerabilities related to authentication paths in Django apps. It reviews code paths that create sessions or credentials and stores them in a human-reviewed `mintmap.lock` file. The action fails CI when the set of reviewed paths changes, providing an explicit list of unanalyzed paths and a published miss rate on unseen projects.
---


Version updated for **https://github.com/mohamedmoatazsec/mintmap** to version **v0.6.0a3**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mintmap-for-django) to find the latest changes.

## Action Summary

MintMap is a CI action that helps developers identify potential security vulnerabilities related to authentication paths in Django apps. It reviews code paths that create sessions or credentials and stores them in a human-reviewed `mintmap.lock` file. The action fails CI when the set of reviewed paths changes, providing an explicit list of unanalyzed paths and a published miss rate on unseen projects.

## What's Changed

This pre-release adds two ways to read a scan and fixes how MintMap exits when a Windows output pipe closes. The analysis rules, catalog, fingerprints and lock format are unchanged.

## Scan output

- `mintmap scan . --queue-only` prints just the review queue. Add `--json report.json` to save the complete report. Thanks to @Soham1660 for #22.
- `mintmap scan . --all-gaps` prints all gaps. The default text report still lists the first 40. Thanks to @Voyagerroc for #20.
- With both options, the terminal shows only the queue. Neither option changes the JSON report.

## Windows

A closed output pipe now returns exit code 128 for buffered and unbuffered output. The test suite checks native path separators and uses Git Bash for the Action test on Windows (#23).

## Install

Use Python 3.11 or newer in a virtual environment.

```bash
python -m pip install mintmap==0.6.0a3
mintmap --version
```

[Full changelog](https://github.com/mohamedmoatazsec/mintmap/compare/v0.6.0a2...v0.6.0a3)
