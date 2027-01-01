---
title: Argus agent red-team scan
date: 2027-01-01 18:49:02 +00:00
tags:
  - gy15901580825
  - GitHub Actions
draft: false
repo: https://github.com/gy15901580825/argus-probe-action
marketplace: https://github.com/marketplace/actions/argus-agent-red-team-scan
version: v2.35.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action runs Argus red-team probes against an AI agent from within CI jobs. It automates security testing by identifying potential vulnerabilities and alerts in your code based on predefined prompts. Key capabilities include installing the `argus-probe` CLI, running automated probes, generating SARIF reports, and uploading them to GitHub for centralized vulnerability management. The action supports various input parameters for customizing probe selection, report format, and behavior.
---


Version updated for **https://github.com/gy15901580825/argus-probe-action** to version **v2.35.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/argus-agent-red-team-scan) to find the latest changes.

## Action Summary

This GitHub Action runs Argus red-team probes against an AI agent from within CI jobs. It automates security testing by identifying potential vulnerabilities and alerts in your code based on predefined prompts. Key capabilities include installing the `argus-probe` CLI, running automated probes, generating SARIF reports, and uploading them to GitHub for centralized vulnerability management. The action supports various input parameters for customizing probe selection, report format, and behavior.

## What's Changed

`@v2` now installs argus-probe 1.38.1 by default. Jobs on `@v2` get it at their next run.

## What changes for your job

- **A scan that stopped early can now finish and fail a build.** In 1.37.0, a broken character in one reply could end the scan. Now the scan goes on, so `fail-on` can find failures it never reached before.
- **A judge or attacker model call is cut after 120 seconds for one try.** If your judge is a slow local model, set `REDTEAM_LLM_TIMEOUT_S` in the job's `env` to a higher number of seconds. If you need more than 300 seconds, raise `REDTEAM_LLM_DEADLINE_S` too.
- The A2A private-callback check tries eight more addresses, so a target that passed can now get `warn`, `fail` or `error`.
- Reports and logs hide the user name, the password and secret-named parameters in the target URL.

The library still has 360 probes, and probe ids are unchanged.

**If your target file has a key or password in the target URL, check old reports and CI logs. If a YAML target file had a syntax error, check the console output and CI logs of that command.** Versions up to 1.38.0 could write the value there. Replace a key that was visible to people who should not have it.

The argus-probe [1.38.0](https://github.com/gy15901580825/Argus/releases/tag/v1.38.0) and [1.38.1](https://github.com/gy15901580825/Argus/releases/tag/v1.38.1) release notes list all changes.

## Stay on the old version

Pin the Action to `@v2.34.0`, or set `argus-version: 1.37.0`. argus-probe 1.37.0 can still write a key or password from the target URL into reports and logs, so keep them out of the URL if you stay on it.

