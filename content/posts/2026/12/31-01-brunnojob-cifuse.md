---
title: CIFuse CI log triage
date: 2026-12-31 01:22:30 +00:00
tags:
  - brunnojob
  - GitHub Actions
draft: false
repo: https://github.com/brunnojob/cifuse
marketplace: https://github.com/marketplace/actions/cifuse-ci-log-triage
version: v0.4.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  CIFuse automates CI triage by analyzing build logs to identify new, resolved, or unchanged failure signatures. It can parse logs offline without network requests and supports various tools like Node.js, pytest, Go, and Cargo. CIFuse also offers options to fail the comparison only for new signatures and provides detailed test reports with local details for Terraform plans and explicit pytest outcomes.
---


Version updated for **https://github.com/brunnojob/cifuse** to version **v0.4.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cifuse-ci-log-triage) to find the latest changes.

## Action Summary

CIFuse automates CI triage by analyzing build logs to identify new, resolved, or unchanged failure signatures. It can parse logs offline without network requests and supports various tools like Node.js, pytest, Go, and Cargo. CIFuse also offers options to fail the comparison only for new signatures and provides detailed test reports with local details for Terraform plans and explicit pytest outcomes.

## What's Changed

## What's new

- Export grouped diagnostics as SARIF 2.1.0 or write reports to a new file with `--output`. Terminal output respects `--no-color`, `NO_COLOR` and TTY detection.
- Group Docker build, Go, pytest and Kotlin/Gradle failures, including consecutive quiet pytest runs. Preserve source locations with file-based router segments such as `[slug]` and `+page`.
- Discover every registered diagnostic rule and bundled demo with `--list-parsers`, available in text and JSON in English and Brazilian Portuguese.
- Open offline log presets in the Workbench and share sanitized reports through bounded, compressed URL fragments.
- Run the local package offline using the new Azure Pipelines, Bitbucket Pipelines and Buildkite examples.

Use `brunnojob/cifuse@v0.4.0` in a workflow or run `npx --yes github:brunnojob/cifuse#v0.4.0 --list-parsers`.

## Contributors

- @MuronaQwQ for terminal color controls, Kotlin/Gradle diagnosis and Workbench sharing (#62, #69, #72).
- @lschiaffino for report output files (#64), @lowlevelbtw for Docker and Gradle/Kotlin diagnostics and Workbench presets (#65, #68, #70), and @Kartikey22196 for pytest grouping (#66).
- @ysfce for Go diagnostics and SARIF export (#67, #71), @senarais for the parser and demo catalog (#96), and @AbhijitK20 for the three CI examples (#97).
- @nabeelbaghoor for file-based router source locations (#100) and @brunnojob for integration and regression coverage.

Thanks for the contributions. New parsers, CI examples and sanitized diagnostic fixtures are welcome.

[Full changelog](https://github.com/brunnojob/cifuse/compare/v0.3.0...v0.4.0)

## Additional changes

Pipe logs directly into CIFuse, cap local evidence with `--max-lines` and copy Markdown summaries. New diagnostics cover Docker, Terraform, Go, Rust, Gradle, Maven, Python and CI infrastructure. Edited logs clear obsolete results. Exports mask additional API key formats.

Thanks to @AbhijitK20, @Deepak-01-tech, @JETSlN, @JuanWithJunJie, @Kartikey22196, @MayurK-cmd, @MuronaQwQ, @WhiteSailLabs, @ahad-hossin, @arthurMPBBY, @drdixit, @imsurya26, @jasonkim9068, @leofdezzz, @lowlevelbtw, @lschiaffino, @mahdiebene, @mbogdanov, @nabeelbaghoor, @ramlokesh05, @rohith200589, @sarthakshetty94, @senarais, @shreyanshverma7, @webdevsamran, @ysfce for contributing to this release. Further contributions are welcome.

