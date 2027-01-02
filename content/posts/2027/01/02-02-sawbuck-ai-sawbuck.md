---
title: "Sawbuck debt gate"
date: 2027-01-02 02:37:42 +00:00
tags:
  - "sawbuck-ai"
  - GitHub Actions
draft: false
repo: "https://github.com/sawbuck-ai/sawbuck"
marketplace: "https://github.com/marketplace/actions/sawbuck-debt-gate"
version: "v0.4.12"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "Sawbuck is a GitHub Action that automates the process of ensuring code changes do not break existing functionality or protected areas. It checks each commit and pull request to verify that any changes result in a working solution, even if they only touch test files or configuration files. Sawbuck ensures that all rules are explicitly written by users through comments or annotations, preventing unintended behavior caused by automated testing tools. The action provides clear feedback on whether changes pass verification or need further attention, enhancing code quality and maintainability."
---


Version updated for **https://github.com/sawbuck-ai/sawbuck** to version **v0.4.12**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sawbuck-debt-gate) to find the latest changes.

## Action Summary

Sawbuck is a GitHub Action that automates the process of ensuring code changes do not break existing functionality or protected areas. It checks each commit and pull request to verify that any changes result in a working solution, even if they only touch test files or configuration files. Sawbuck ensures that all rules are explicitly written by users through comments or annotations, preventing unintended behavior caused by automated testing tools. The action provides clear feedback on whether changes pass verification or need further attention, enhancing code quality and maintainability.

## What's Changed

- **Ten more test tools that find no tests say so too:** unittest (before Python 3.12), Bun, Deno, RSpec, minitest,
  ExUnit, PHPUnit, Pest, Mocha and Gradle. The check is now `inconclusive` (exit 3) there, as it has been for `cargo test`
  and `go test` since 0.4.11. It used to pass. The pull request check fails on it too, so a new project on one of them
  needs one test first, or `inconclusive: pass` in its workflow.
- **A release's receipt no longer asks you for a step you've done.** In `release.json`, a step in `owner_after_tag` can
  name the check after release that shows it's done: `{"say": "...", "until": "<that check's what>"}`. Once the check
  passes, the receipt leaves the step out. A step that names no check is now marked "not checked", so you look before
  you repeat it. `sawbuck release init` writes the new form for a Drupal module.
- **When a check after release was itself wrong, the receipt says what to do:** mend it in `release.json`, then run
  `sawbuck release after <N>` again.

<!-- covers: #73, #74 -->

