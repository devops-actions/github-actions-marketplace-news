---
title: Kida Report
date: 2027-01-01 19:04:40 +00:00
tags:
  - lbliii
  - GitHub Actions
draft: false
repo: https://github.com/lbliii/kida
marketplace: https://github.com/marketplace/actions/kida-report
version: v0.17.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Kida is a Python library that allows you to render HTML templates with embedded Python code. It escapes text by default and supports rendering lists and blocks. Key capabilities include defining components, validating calls for errors, and handling different types of input values in templates.
---


Version updated for **https://github.com/lbliii/kida** to version **v0.17.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/kida-report) to find the latest changes.

## Action Summary

Kida is a Python library that allows you to render HTML templates with embedded Python code. It escapes text by default and supports rendering lists and blocks. Key capabilities include defining components, validating calls for errors, and handling different types of input values in templates.

## What's Changed

Recognize blocks rendered by name, check extra template roots and count distinct templates.

If you are upgrading from 0.16, rebuild sealed template bundles for the 0.17 runtime.

### Added

- `Environment(rendered_blocks=...)` and `env.register_rendered_block(name)` record block names that callers render with `render_block()`, so frameworks can mark HTMX out-of-band regions and skip K-WARN-003 for those names.
- `kida check` accepts repeatable `--template-root PATH|PACKAGE:PATH` so parents from another package resolve, and repeatable `--rendered-block NAME` so checker environments can register blocks rendered by `render_block()`.
- `render_stats()` now also records `unique_templates_executed`, the count of distinct template names whose bodies ran. `templates_executed` still counts every include, extends, and uncached import execution.

### Fixed

- K-WARN-003 no longer treats a child `{% block %}` as dead when a caller renders it by name. Compile-time warnings and `kida check` share one analysis. Register those names with `Environment(rendered_blocks=...)` or `env.register_rendered_block(name)`, or suppress one site with `{# kida: noqa: K-WARN-003 #}`. The warning now says the block only renders via `render_block()`.

