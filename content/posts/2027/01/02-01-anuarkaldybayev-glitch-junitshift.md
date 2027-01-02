---
title: "JUnitShift snapshot comparison"
date: 2027-01-02 01:52:29 +00:00
tags:
  - "anuarkaldybayev-glitch"
  - GitHub Actions
draft: false
repo: "https://github.com/anuarkaldybayev-glitch/junitshift"
marketplace: "https://github.com/marketplace/actions/junitshift-snapshot-comparison"
version: "v1.1.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "JUnitShift is a GitHub Action that compares two JUnit XML reports to identify which tests broke, disappeared, or passed only after a retry. It helps automate the process of detecting changes in test outcomes during CI pipelines without relying on external services or tokens. The action can gate pull requests on new failures while keeping known failures visible."
---


Version updated for **https://github.com/anuarkaldybayev-glitch/junitshift** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/junitshift-snapshot-comparison) to find the latest changes.

## Action Summary

JUnitShift is a GitHub Action that compares two JUnit XML reports to identify which tests broke, disappeared, or passed only after a retry. It helps automate the process of detecting changes in test outcomes during CI pipelines without relying on external services or tokens. The action can gate pull requests on new failures while keeping known failures visible.

## What's Changed

Download report.html below to explore a synthetic checkout test run. Open it locally, expand the groups and compare the before and after states.

Generate your own report with `junitshift baseline.xml current.xml --html > report.html`. Use `--redact` for counts only. CI exit codes and JSON schema 1 are unchanged.

[Install and reproduce the public XML checks](https://github.com/anuarkaldybayev-glitch/junitshift/tree/v1.1.0#readme). Feedback on suite naming and retry markers is welcome in Issues. Use synthetic examples without private logs.
