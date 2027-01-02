---
title: "Practa11y Accessibility PR Check"
date: 2027-01-02 09:56:16 +00:00
tags:
  - "practa11y"
  - GitHub Actions
draft: false
repo: "https://github.com/practa11y/a11y-pr-check"
marketplace: "https://github.com/marketplace/actions/practa11y-accessibility-pr-check"
version: "v0.1.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "This GitHub Action automates accessibility checks on web applications by analyzing URLs or local HTML files and providing a plain-English fix for each WCAG 2.2 issue found in pull requests. It updates a single comment on the pull request, summarizes findings with severity counts, and provides how-to-fix guidance. The action supports various ways to scan applications, including using preview URLs, static HTML files, or local servers, and can handle new versus existing issues when a baseline is provided."
---


Version updated for **https://github.com/practa11y/a11y-pr-check** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/practa11y-accessibility-pr-check) to find the latest changes.

## Action Summary

This GitHub Action automates accessibility checks on web applications by analyzing URLs or local HTML files and providing a plain-English fix for each WCAG 2.2 issue found in pull requests. It updates a single comment on the pull request, summarizes findings with severity counts, and provides how-to-fix guidance. The action supports various ways to scan applications, including using preview URLs, static HTML files, or local servers, and can handle new versus existing issues when a baseline is provided.

## What's Changed

First public release of Practa11y Accessibility PR Check, a free, MIT-licensed GitHub Action that checks pull requests for accessibility issues.

## Features

- Scan URLs, preview deployments, a locally started server, static HTML files, or HTML files changed in a pull request.
- Use axe-core with Playwright to check WCAG 2.2 Level AA by default, with configurable WCAG versions, levels and rules.
- Report findings in one pull request comment that updates on each run, plus a job summary, optional annotations, JSON and SARIF.
- Group findings by severity and WCAG success criterion, with plain-English fixes and links to W3C Understanding pages.
- Choose the severity that fails the job, or supply a baseline and fail only on new issues.
- Use the default GitHub token, with no API key or personal access token required.

## Usage

```yaml
- uses: practa11y/a11y-pr-check@v0
  with:
    paths: "**/*.html"
```

Pin to `@v0.1.0` or a commit SHA if you want an exact version.

## Known limitations

- Tested on GitHub-hosted Ubuntu runners.
- Fork pull requests normally receive a read-only token, so the comment may be skipped. The job summary still contains the report.
- Automated checks find only part of WCAG. A passing result is not a conformance claim; use the [WCAG 2.2 checklist](https://github.com/practa11y/wcag-2.2-checklist) for manual testing.

Full documentation: https://github.com/practa11y/a11y-pr-check#readme
