---
title: dontrun pull request scan
date: 2026-12-29 12:05:52 +00:00
tags:
  - wubeZ
  - GitHub Actions
draft: false
repo: https://github.com/wubeZ/dontrun
marketplace: https://github.com/marketplace/actions/dontrun-pull-request-scan
version: v0.9.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The dontrun action checks repositories or zips for files that run independently, such as git hooks, postinstall scripts, and AI agent configurations. It helps identify potential security risks and provides guidance on how to address them without running any code from the project. Users can scan individual folders or zip files, check GitHub repo links, view results in a browser, and integrate with CI for automated scanning.
---


Version updated for **https://github.com/wubeZ/dontrun** to version **v0.9.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/dontrun-pull-request-scan) to find the latest changes.

## Action Summary

The dontrun action checks repositories or zips for files that run independently, such as git hooks, postinstall scripts, and AI agent configurations. It helps identify potential security risks and provides guidance on how to address them without running any code from the project. Users can scan individual folders or zip files, check GitHub repo links, view results in a browser, and integrate with CI for automated scanning.

## What's Changed

dontrun 0.9.0

### Added

- Checks for Gradle and MSBuild, which IDEs run when they open a project. IntelliJ and Android Studio run Gradle scripts on sync, and Visual Studio and Rider run MSBuild targets in design-time builds. New rules: `gradle-script` for a script, or code in `buildSrc`, that decodes text into a shell or runs what it downloads, the shape of a payload seen in fake take-homes; `gradle-remote-script` for `apply from:` a URL; `gradle-wrapper-url` for a wrapper that downloads Gradle from an unusual host or runs a zip the project ships; `msbuild-command` for `<Exec>` commands and build events that decode into a shell or use a download-and-run loader; and `msbuild-inline-task` for inline C# tasks that download or decode code and run it. Builds that download a tool or decode a signing key into a file aren't reported.
- JSON output has a `verdict` field, `critical`, `warning` or `clean`, and an `old_tags` field on each finding.
- A GitHub Action that reports only what a pull request adds that runs on its own, as annotations on the pull request and a job summary, with an optional upload to code scanning. A project's existing install scripts don't warn on every pull request. It runs on `pull_request` events only, runs dontrun from its own files at the pinned commit, and installs its dependencies pinned by hash. See [docs/action.md](docs/action.md) ([#35](https://github.com/wubeZ/dontrun/issues/35)).
- `dontrun diff BASE HEAD`, which reports the findings HEAD adds compared with BASE, read from `.git` without a checkout. `--github` prints GitHub Actions annotations and writes a job summary and step outputs, and `--sarif-file` also writes SARIF.

### Changed

- The scan page's list of checks names Gradle and .NET projects.
- SARIF output leaves out findings only on old tags and counts them in `oldTagFindings`.
- `refs_scanned` lists the default branch first.

### Fixed

- A download piped into a shell in a man page, such as Express's `docs/guide.1`, or in a file that isn't code under a folder such as `docs` or `man`, is a warning instead of critical. Nothing runs those files on their own. Scripts and build files in a docs folder are still critical.
- A finding that's on no branch and only on tags that are earlier commits of the default branch no longer makes the verdict critical. It's listed under "Only on old tags" and counts toward the verdict and exit code as a warning. `dontrun https://github.com/expressjs/express` said "Don't open" because of an install script in tags from 2010, and now exits 1. A tag outside the default branch's history still counts like a branch, so a brief that points at a tag is still caught. `dontrun guard`, `dontrun hook` and the scan page follow the same verdict ([#43](https://github.com/wubeZ/dontrun/issues/43)).
- The 200-ref limit can no longer drop the default branch, which is now scanned first.
- A finding on the default branch of a repo URL no longer says "only on main". A clone checks that branch out, so the finding is reported like one in the files as given ([#46](https://github.com/wubeZ/dontrun/issues/46)).
- With `--no-branches`, a branch that sorts before the default branch and is on the same commit, such as `alpha` next to `main`, is no longer scanned in its place, so its findings don't say "only on alpha". Thanks to @DankOMaster.


