---
title: Accessibility Scanner (axe-core CI)
date: 2026-12-29 23:55:52 +00:00
tags:
  - Bishop81
  - GitHub Actions
draft: false
repo: https://github.com/Bishop81/accessibility-scanner-cli
marketplace: https://github.com/marketplace/actions/accessibility-scanner-axe-core-ci
version: v0.3.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The accessibility-scanner-cli GitHub Action automates real-time WCAG accessibility testing on URLs using Chrome. It fails the build if new violations are found and provides machine-readable output for CI integration. The action supports various options to customize test behavior, such as fail-on level, Chrome path, timeout, and allowing HTTP errors.
---


Version updated for **https://github.com/Bishop81/accessibility-scanner-cli** to version **v0.3.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/accessibility-scanner-axe-core-ci) to find the latest changes.

## Action Summary

The accessibility-scanner-cli GitHub Action automates real-time WCAG accessibility testing on URLs using Chrome. It fails the build if new violations are found and provides machine-readable output for CI integration. The action supports various options to customize test behavior, such as fail-on level, Chrome path, timeout, and allowing HTTP errors.

## What's Changed

CLI: `npm i -g accessibility-scanner-cli@0.3.0` (bin: `a11y-scan`)
Action: `uses: Bishop81/accessibility-scanner-cli@v0.3.0`


- Contrast: see-through text is measured as it is painted. Text on stacked backgrounds, under or partly over another element, or with something painted in between is left for manual review instead of being guessed (scan engine revisions 8 to 10).

Security and correctness fixes. This is a minor version rather than a patch because some of
them can turn a build red that used to be green. Below 1.0, a minor version is where breaking
changes go, so `^0.2.4` does not pick it up. Unpinned `npx` does.

### A page that could not be scanned is no longer a pass

If a page never loaded (server down, wrong hostname, timeout, crash), the CLI printed the error,
then "Passed", and exited 0. A page that answered with an error such as 404 or 500 had its error
page scanned instead, and could pass too. Both now count as not scanned. The CLI prints which pages
were not scanned and exits **3**. This applies with `--fail-on none` too, and takes priority over
exit code 1 when a run has both violations and unscanned pages.

`--json` has three new fields next to `results`: `status` (`passed`, `violations` or
`notScanned`), `exitCode`, and `notScanned` (the list of URLs).

If a build starts failing with exit code 3, that page was not being checked before either.

Any answer of HTTP 400 or higher counts as an error page. A redirect is judged by the page it ends
on. If you mean to scan an error page, such as your own 404 page, use the new `--allow-http-errors`
option, or `allow-http-errors: true` in the GitHub Action.

### Sites with a strict content security policy can be scanned

A policy such as `script-src 'self'` used to block the scan itself. The CLI now runs its checks in a way
the policy does not block, and without switching the policy off, so the page is tested as visitors
see it. A page whose policy turns off all scripts (`sandbox`) cannot be tested. The CLI used to hang
on it. It now reports it as not scanned after about 30 seconds.

### Page text cannot control your terminal or CI log

The report prints text from the page. Control characters, hidden characters and line breaks are now removed
from it, so a page cannot send terminal codes or GitHub log commands. `--json` output is unchanged.

### Chrome runs with its sandbox

Chrome was started with its sandbox off, so a hostile page with a working browser exploit
could have reached your files. The sandbox is now on.

It cannot start when Chrome runs as root, which includes many containers. The CLI then stops
with exit code 2 and explains why. If you trust every page you scan, `--no-sandbox` or
`A11Y_NO_SANDBOX=1` turns the sandbox off, with a warning on each run. It is never turned off
for you.

### GitHub Action: inputs can no longer run as commands

`urls` and `fail-on` were pasted into a shell script, so a workflow that built a URL from a
branch name could be made to run commands. They are now passed as plain values. Several URLs
still work, separated by spaces or new lines. Each must start with `http://` or `https://`, and
`fail-on` must be one of its listed values. Options can no longer be passed through `urls`.

The Action also runs a fixed version of the CLI, from an empty folder. Before, it ran the newest version from
the checked-out code, where a pull request could plant a package with the same name and have it run
instead. If you set `CHROME_PATH` for the Action, use a full path.

This needs the `v0.3.0` tag of the Action. Older tags keep the old script and the newest CLI.


