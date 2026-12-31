---
title: PatchScope diff review
date: 2026-12-31 03:10:24 +00:00
tags:
  - brunnojob
  - GitHub Actions
draft: false
repo: https://github.com/brunnojob/patchscope
marketplace: https://github.com/marketplace/actions/patchscope-diff-review
version: v2.5.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  PatchScope is an open-source tool that automates static analysis of Git diffs to identify security risks, such as leaked credentials and risky workflows, as well as issues like breaking changes and regressions. It provides a command-line interface, GitHub Action, and offline Workbench for analyzing code changes locally without relying on AI or external APIs.
---


Version updated for **https://github.com/brunnojob/patchscope** to version **v2.5.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/patchscope-diff-review) to find the latest changes.

## Action Summary

PatchScope is an open-source tool that automates static analysis of Git diffs to identify security risks, such as leaked credentials and risky workflows, as well as issues like breaking changes and regressions. It provides a command-line interface, GitHub Action, and offline Workbench for analyzing code changes locally without relying on AI or external APIs.

## What's Changed

## What's new

- Discover every rule and its default severity with `patchscope --list-rules` or `--list-rules --format json`. Use `--summary-only` for a compact severity and file overview.
- Review a wider range of risky changes, including CORS, dynamic execution, literal JWT signing keys, SQL construction and destructive statements, raw HTML sinks, and risky mobile, Kubernetes and cloud settings.
- Flag newly added binaries and oversized files, focused tests and removed assertions. Branch counting handles JavaScript private names and Python floor division.
- Markdown groups findings by severity. The offline Workbench can share sanitized findings in a link, and the SARIF guide includes a code-scanning upload example.
- Inline suppressions require a rule enabled by trusted repository policy and a reason. The Jenkins example supports offline analysis with a preloaded target ref and a reviewed local package.

Use `brunnojob/patchscope@v2.5.0` in a workflow or run `npx --yes github:brunnojob/patchscope#v2.5.0 --list-rules`.

## Contributors

- @0xx92 for the CORS checks (#97), @MikeFTV for dynamic execution detection (#98), and @Coder7895 for JWT signing-key prompts (#99).
- @ysfce for file-size review, severity-grouped Markdown, SQL and HTML prompts, cloud rules, SARIF documentation and Workbench links (#102, #103, #120, #121, #127, #128, #129).
- @canmedet for SQL construction detection and its follow-up refinements (#104, #106).
- @namanraii for test review and the compact terminal summary (#118, #119), @hexadi-dev for mobile configuration checks (#123), and @parthkhxndelwal for Kubernetes reviews and inline suppressions (#124, #125).
- @AbhijitK20 and @nabeelbaghoor for the Jenkins proposals (#151, #152), and @nabeelbaghoor for branch counting and the rule catalog (#153, #155).
- @brunnojob for integration and regression coverage.

Thanks for the contributions. Focused rules, documentation improvements and sanitized real-world fixtures are welcome.

[Full changelog](https://github.com/brunnojob/patchscope/compare/v2.4.0...v2.5.0)

## Additional changes

Download a standalone HTML report or stream findings as NDJSON. Review removed CI steps, database files, disabled security headers, private IP addresses and string-based timers. Initial commits are scanned even when log.showRoot is disabled. Printed reports omit the raw diff.

Thanks to @0xx92, @AbhijitK20, @AndrewDisco, @Brilliancoder, @Coder7895, @Frederick0109, @JuanWithJunJie, @Malekabokhatwa, @MikeFTV, @Yuren0312, @ayushkli86, @canmedet, @drdixit, @hansliu-dev, @hdphuc201, @he-tai, @hexadi-dev, @imsurya26, @judelahage, @leofdezzz, @nabeelbaghoor, @namanraii, @parthkhxndelwal, @sarthakshetty94, @shreyanshverma7, @wakashegepromax, @yashnimde-ship-it, @ysfce for contributing to this release. Further contributions are welcome.

