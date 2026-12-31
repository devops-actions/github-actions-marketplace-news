---
title: pq-doctor
date: 2026-12-31 10:00:15 +00:00
tags:
  - fakiolinho
  - GitHub Actions
draft: false
repo: https://github.com/fakiolinho/pq-doctor
marketplace: https://github.com/marketplace/actions/pq-doctor
version: v0.65.4
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The `pq-doctor` GitHub Action is designed to help developers assess and remediate their stack's post-quantum security status. It scans various layers of a system, including the operating system, web services (HTTPS), network configurations (SSL/TLS), and critical applications (like Asterisk and SSH) to identify which components support post-quantum cryptography. The tool provides a detailed report with recommendations for fixing any non-PQ ready components, ensuring that systems remain secure against quantum attacks.
---


Version updated for **https://github.com/fakiolinho/pq-doctor** to version **v0.65.4**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pq-doctor) to find the latest changes.

## Action Summary

The `pq-doctor` GitHub Action is designed to help developers assess and remediate their stack's post-quantum security status. It scans various layers of a system, including the operating system, web services (HTTPS), network configurations (SSL/TLS), and critical applications (like Asterisk and SSH) to identify which components support post-quantum cryptography. The tool provides a detailed report with recommendations for fixing any non-PQ ready components, ensuring that systems remain secure against quantum attacks.

## What's Changed


### Added

- Workflow release-version check tied to tags (`scripts/check_workflow_versions.py`), version threshold file `index/version_thresholds.yaml` with documented/measured evidence and generator conflict checks, base-image `decided_by` lookup, Node/Go verdicts from the version table, and mobile workflow version checks.
- **Citable software and dataset.** Software citation metadata in `CITATION.cff` and `.zenodo.json`; dataset citation in `index/CITATION.cff` with `index/DATASET.md` and a deterministic `scripts/build_dataset_deposit.py` deposit bundle; "Cite this" plain-text and BibTeX blocks on the index home, product, report and data pages; report Scholar meta tags; Dataset and SoftwareSourceCode JSON-LD; citation metadata in the README, docs, `llms.txt` and npm/PyPI packages.
- **Dynamic mobile case dispatch.** `.github/workflows/index-mobile.yml` builds the matrix for single-case dispatch so unrelated mobile cases are not queued.
- **Software DOI for this release:** https://doi.org/10.5281/zenodo.25815053.


