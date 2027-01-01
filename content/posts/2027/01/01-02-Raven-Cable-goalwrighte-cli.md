---
title: Goalwrighte Run
date: 2027-01-01 02:42:13 +00:00
tags:
  - Raven-Cable
  - GitHub Actions
draft: false
repo: https://github.com/Raven-Cable/goalwrighte-cli
marketplace: https://github.com/marketplace/actions/goalwrighte-run
version: v1.25.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The Goalwrighte CLI automates the process of starting and assessing Goals on Goalwrighte Cloud. It ensures that each Goal's status is verified by either a Member or an Assessor, and it exits with appropriate exit codes based on the results. The action handles verification requirements and waits for the Assessment to complete before exiting.
---


Version updated for **https://github.com/Raven-Cable/goalwrighte-cli** to version **v1.25.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/goalwrighte-run) to find the latest changes.

## Action Summary

The Goalwrighte CLI automates the process of starting and assessing Goals on Goalwrighte Cloud. It ensures that each Goal's status is verified by either a Member or an Assessor, and it exits with appropriate exit codes based on the results. The action handles verification requirements and waits for the Assessment to complete before exiting.

## What's Changed

Goalwrighte CLI v1.25.0

This release adds WordPress staging instructions to the CLI help. The [WordPress guide](https://github.com/Raven-Cable/goalwrighte-cli/blob/v1.25.0/docs/wordpress-staging.md) uses `v1.24.0` as an example of pinning an earlier release. To install **v1.25.0** with the built-in guidance on macOS or Linux, use the following commands.

```sh
export GOALWRIGHTE_VERSION=v1.25.0
curl -fsSL "https://raw.githubusercontent.com/Raven-Cable/goalwrighte-cli/$GOALWRIGHTE_VERSION/install.sh" | sh
"$HOME/.local/bin/goalwrighte" version
```

Follow the [interactive WordPress walkthrough](https://github.com/Raven-Cable/goalwrighte-cli/blob/v1.25.0/README.md#checking-a-hosted-wordpress-staging-site) for a hosted HTTPS staging site.
