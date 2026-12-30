---
title: Shaded Jar Origin Scan
date: 2026-12-30 09:20:32 +00:00
tags:
  - sathiya6060
  - GitHub Actions
draft: false
repo: https://github.com/sathiya6060/shaded-jar-origin
marketplace: https://github.com/marketplace/actions/shaded-jar-origin-scan
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The GitHub Action `sathiya6060/shaded-jar-origin` scans a built Java JAR file for hidden libraries. It uses fingerprint matching to identify libraries that have been shaded and removed their metadata during the build process. The action is useful for detecting vulnerable or malicious libraries within a fat JAR, providing a detailed report of detected libraries and versions in the job summary and outputting a JSON report for further analysis.
---


Version updated for **https://github.com/sathiya6060/shaded-jar-origin** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/shaded-jar-origin-scan) to find the latest changes.

## Action Summary

The GitHub Action `sathiya6060/shaded-jar-origin` scans a built Java JAR file for hidden libraries. It uses fingerprint matching to identify libraries that have been shaded and removed their metadata during the build process. The action is useful for detecting vulnerable or malicious libraries within a fat JAR, providing a detailed report of detected libraries and versions in the job summary and outputting a JSON report for further analysis.

## What's Changed

First GitHub Marketplace release of the Shaded Jar Origin Scan action.

Scan a fat/uber jar in CI for Java libraries shaded into it, even after package relocation and metadata removal, by bytecode fingerprint.

Usage:

```yaml
- uses: sathiya6060/shaded-jar-origin@v1
  with:
    jar: build/libs/app-all.jar
    index: index.json
    fail-on-detect: 'true'
```

Self-test workflow verified: detects the shaded fixture at coverage 1.0.
