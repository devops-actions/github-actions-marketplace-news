---
title: enterprise-admin-ui audit
date: 2026-12-29 17:01:58 +00:00
tags:
  - vietIT2002
  - GitHub Actions
draft: false
repo: https://github.com/vietIT2002/enterprise-admin-ui
marketplace: https://github.com/marketplace/actions/enterprise-admin-ui-audit
version: v0.9.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The enterprise-admin-ui GitHub Action automates the creation of professional admin screens by teaching Claude Code, Codex, Cursor and GitHub Copilot how mature business software behaves. It solves problems related to designing complex admin interfaces and improves task efficiency through pre-built patterns and best practices. The key capabilities include generating missing features like pagination, filtering, and state management, as well as enhancing accessibility and user experience through semantic tagging.
---


Version updated for **https://github.com/vietIT2002/enterprise-admin-ui** to version **v0.9.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/enterprise-admin-ui-audit) to find the latest changes.

## Action Summary

The enterprise-admin-ui GitHub Action automates the creation of professional admin screens by teaching Claude Code, Codex, Cursor and GitHub Copilot how mature business software behaves. It solves problems related to designing complex admin interfaces and improves task efficiency through pre-built patterns and best practices. The key capabilities include generating missing features like pagination, filtering, and state management, as well as enhancing accessibility and user experience through semantic tagging.

## What's Changed

Find mistakes in your admin screens straight from the source code, with no browser and no running app:

```bash
npx -y github:vietIT2002/enterprise-admin-ui scan src
```

### New
- **Source scan.** 34 rules for React, Vue, Svelte, Angular, HTML and server templates. Each finding names the file, the line and the fix. [See every rule](https://github.com/vietIT2002/enterprise-admin-ui/blob/v0.9.0/docs/scan.md).
- **GitHub Action.** Add `scan: src`, and each finding shows on its line in the pull request, with a summary on the run page.
- **Audit.** `--viewport 390x844` checks tablet and phone widths. Two new rules find fields without a proper label.
- **Templates and references.** More page states, menus that work from the keyboard, a phone layout, multi-step forms, approvals, and safer CSV import and export.
- **Locale profiles.** tr-TR and en-IN.

### Fixed
Fewer false alarms in the audit, and many fixes in the page templates and code examples.

### Before you update
- The audit now has 27 rules, so a page that scored 100 can lose points. An Action pinned to `@v0.8.0` does not change.
- The audit gives no score to a page that is empty, is not HTML or lacks its stylesheet. It exits with 2 and says why.
- The Action stops when `states`, `checks`, `disposable` or `strict` is neither `true` nor `false`.

Thank you @daichunghy, @GodBoii, @epangar, @moaedsamer, @k1yr5 and @sapeyasapeya-create for your contributions!

[Full list of changes](https://github.com/vietIT2002/enterprise-admin-ui/blob/v0.9.0/CHANGELOG.md)

