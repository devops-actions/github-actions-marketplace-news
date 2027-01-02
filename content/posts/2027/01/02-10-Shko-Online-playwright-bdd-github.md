---
title: "Playwright BDD Report"
date: 2027-01-02 10:17:15 +00:00
tags:
  - "Shko-Online"
  - GitHub Actions
draft: false
repo: "https://github.com/Shko-Online/playwright-bdd-github"
marketplace: "https://github.com/marketplace/actions/playwright-bdd-report"
version: "v1.0.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "This GitHub Action generates and displays Playwright BDD reports directly from a workflow, automatically opening them in the browser. It supports Cucumber and Playwright HTML reports, allowing users to view test results without downloading or unzipping artifacts. The action includes options for filtering failed scenarios, customizing report names, and managing media attachments efficiently, with robust error handling for missing reports."
---


Version updated for **https://github.com/Shko-Online/playwright-bdd-github** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/playwright-bdd-report) to find the latest changes.

## Action Summary

This GitHub Action generates and displays Playwright BDD reports directly from a workflow, automatically opening them in the browser. It supports Cucumber and Playwright HTML reports, allowing users to view test results without downloading or unzipping artifacts. The action includes options for filtering failed scenarios, customizing report names, and managing media attachments efficiently, with robust error handling for missing reports.

## What's Changed

Publish [playwright-bdd](https://vitalets.github.io/playwright-bdd/) reports from a workflow and open them in the browser, straight from the run.

```yaml
- uses: Shko-Online/playwright-bdd-github@v1
  if: ${{ !cancelled() }}
```

- **One page, one click.** The Cucumber report, the Playwright report, or both, with their screenshots. Nothing to download or unzip, and no token.
- **Traces and videos on demand.** They are stored next to the page and load when you first open one. Traces open in the Playwright Trace Viewer, over the report.
- **Results in the job summary.** Counts, a table of features, and the errors of failed scenarios, with links to their tests in the Playwright report.

Works on github.com and GitHub Enterprise Cloud, not on GitHub Enterprise Server. See the [README](https://github.com/Shko-Online/playwright-bdd-github/blob/v1.0.0/README.md) for setup and inputs.

