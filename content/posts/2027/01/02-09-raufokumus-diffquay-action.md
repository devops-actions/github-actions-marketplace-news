---
title: "DiffQuay Suite"
date: 2027-01-02 09:54:09 +00:00
tags:
  - "raufokumus"
  - GitHub Actions
draft: false
repo: "https://github.com/raufokumus/diffquay-action"
marketplace: "https://github.com/marketplace/actions/diffquay-suite"
version: "v0.6.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "The GitHub Action `diffquay-action` checks local API endpoints against a portable suite of GET recordings, ensuring compatibility and performance. It identifies changes in JSON types, missing fields, unexpected HTTP statuses, and slow responses, providing detailed reports for analysis and debugging. The action supports both v1 and v2 suites with policy-aware checks, allowing for version control and tracking of test configurations. Users can review results through CI Report Explorer and upload artifacts to track changes over time."
---


Version updated for **https://github.com/raufokumus/diffquay-action** to version **v0.6.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/diffquay-suite) to find the latest changes.

## Action Summary

The GitHub Action `diffquay-action` checks local API endpoints against a portable suite of GET recordings, ensuring compatibility and performance. It identifies changes in JSON types, missing fields, unexpected HTTP statuses, and slow responses, providing detailed reports for analysis and debugging. The action supports both v1 and v2 suites with policy-aware checks, allowing for version control and tracking of test configurations. Users can review results through CI Report Explorer and upload artifacts to track changes over time.

## What's Changed

Replay up to 20 recorded GET requests against a local API on a Linux runner. Check JSON structure, HTTP status and optional latency limits. Get a job summary, JSON and JUnit results.

```yaml
- uses: raufokumus/diffquay-action@v0.6.0
  with:
    bundle: tests/store.suite.json
    target: http://127.0.0.1:4000
    limit-ms: '500'
```

Use a trusted suite with a disposable test service. [Export a suite from DiffQuay](https://github.com/raufokumus/diffquay/tree/v0.6.0#portable-suites).
