---
title: "Argus agent red-team scan"
date: 2027-01-02 10:03:40 +00:00
tags:
  - "gy15901580825"
  - GitHub Actions
draft: false
repo: "https://github.com/gy15901580825/argus-probe-action"
marketplace: "https://github.com/marketplace/actions/argus-agent-red-team-scan"
version: "v2.37.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "This GitHub Action automates red-team scanning of AI agents using the Argus tool. It installs the `argus-probe` CLI, runs probes against specified targets, and generates a SARIF report. The action supports customizable probe IDs, output formats, and severity thresholds for failing scans. It uploads reports to GitHub code scanning with specific alert handling and visibility options based on the target spec file's differences in pull requests."
---


Version updated for **https://github.com/gy15901580825/argus-probe-action** to version **v2.37.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/argus-agent-red-team-scan) to find the latest changes.

## Action Summary

This GitHub Action automates red-team scanning of AI agents using the Argus tool. It installs the `argus-probe` CLI, runs probes against specified targets, and generates a SARIF report. The action supports customizable probe IDs, output formats, and severity thresholds for failing scans. It uploads reports to GitHub code scanning with specific alert handling and visibility options based on the target spec file's differences in pull requests.

## What's Changed

The job summary now shows the notes of the scan for every report format.

- With `sarif`, `html` and `junit`, the summary says why a scan was incomplete or what to check. Before, only `json` showed a reason.
- If every attack was blocked and the report says nothing about the connection, the summary adds: "Every attack was blocked. Whether the connection works was not checked."

The default argus-probe version stays 1.39.0. Outputs, counts, the gate and exit codes do not change.

