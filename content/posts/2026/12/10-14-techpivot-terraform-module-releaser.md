---
title: Terraform Module Releaser
date: 2026-12-10 14:48:34 +00:00
tags:
  - techpivot
  - GitHub Actions
draft: false
repo: https://github.com/techpivot/terraform-module-releaser
marketplace: https://github.com/marketplace/actions/terraform-module-releaser
version: v2.3.0
dependentsNumber: "34"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the process of managing Terraform modules in GitHub monorepos. It helps in creating independent versions, lean downloads, and versions from commit messages by analyzing pull requests and commit messages. It posts a release plan before merging and generates wiki pages with usage examples, terraform-docs output, and changelogs for each module. The action supports both GitHub.com and GHES.
---


Version updated for **https://github.com/techpivot/terraform-module-releaser** to version **v2.3.0**.
- This publisher is shown as 'verified' by GitHub.

- This action is used across all versions by **34** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/terraform-module-releaser) to find the latest changes.

## Action Summary

This GitHub Action automates the process of managing Terraform modules in GitHub monorepos. It helps in creating independent versions, lean downloads, and versions from commit messages by analyzing pull requests and commit messages. It posts a release plan before merging and generates wiki pages with usage examples, terraform-docs output, and changelogs for each module. The action supports both GitHub.com and GHES.

## What's Changed

## 2.3.0 (2026-12-10)

### ✨ New Features

- **Pull Request Title Can Set the Release Type** 🏷️: New `analyze-pr-title` input. When enabled, the pull request title is analyzed as one more commit message for every module the pull request changes, so a squash-merge title such as `feat!: drop provider v3` raises the release type without rewording each commit. The highest type across the title and the commits wins, so the title never lowers a level that a commit matched, and it never releases a module that has no changes. Defaults to `false`, so existing behavior is unchanged. @adamlarsonlee (#560)

- **Release Plan Footnotes** 📝: The Release Plan comment now adds a footnote to a version whose release type did not come from the module's own commits. One footnote marks a version that the pull request title set. The other marks a version that fell back to `default-semver-level` because nothing matched a rule of the active `semver-mode`, and it appears whether or not `analyze-pr-title` is enabled. Every other version looks as it did before. @virgofx (#564)

### 🛠 Improvements

- **Clearer Error for Unexpected Event Payloads** 🛡️: The action now checks every field it reads from the pull request event before using it. A payload whose `pull_request`, `base` or `repository` was null used to crash with a `TypeError`; it now stops with the intended "did not match expected pull_request event payload" error. @virgofx (#584)

### 📚 Documentation

- **README Rewrite** 📖: A shorter introduction and feature list, one-line input descriptions, and a reworked "Understanding the Filtering Options" section with pattern rules and a worked example for modules that contain examples and tests. New sections cover "Using the Pull Request Title" and "Terraform Docs Installation", and a note explains both release plan footnotes. @virgofx (#583) (#580)

- **Details Corrected Against the Code** ✅: Getting Started now warns that `delete-legacy-tags` removes every tag and release that does not belong to a current module, including ones the action did not create, and that every merge replaces the wiki's contents. The `action.yml` descriptions are corrected as well: `default-semver-level` applies only when nothing matches a rule, `default-first-tag` also accepts `#.#.#`, and in `sha` mode the ref comment is the version. @virgofx (#583)

### 🔧 Developer Experience

- **One Tool for Formatting and Linting** 🧹: Biome now formats and lints Markdown and YAML as well as TypeScript and JSON, so Prettier and textlint are removed. Removing textlint also closes the four open Dependabot alerts it was the source of. @virgofx (#581)

- **Coverage and Code Quality in CI** 📊: The test workflow uploads line coverage to GitHub Code Quality, CodeQL runs the `security-and-quality` query suite, and SonarQube is skipped on pull requests from forks, so their test run no longer fails. @virgofx (#581)

- **Tests Find a GitHub Token Themselves** 🔑: The tests that call the real GitHub API take a token from `GITHUB_TOKEN`, `GH_TOKEN`, `GITHUB_TOKEN_FILE` or `gh auth token`, inside the devcontainer too, and fail with setup instructions when none is found. @virgofx (#586)

- **Type Checking Matches the Runner** 🎯: `tsconfig.json` sets `lib` to `ES2025`, so browser globals and built-ins newer than Node 24 fail type checking instead of failing on the runner. The Node version docs are refreshed with it. @virgofx (#585)

- **Vitest 5 and a Leaner Devcontainer** 🧪: The test suite moves to Vitest 5, and the devcontainer no longer installs the GitHub CLI feature. @virgofx (#528) (#529) (#583)

### 📦 Dependencies

42 Dependabot pull requests and two manual refreshes (#528, #581), one line per dependency. Versions are v2.2.1 → v2.3.0.

**Runtime** (bundled into the action)

- `minimatch` 10.2.6 → 11.0.12 (#554) (#558) (#563) (#567) (#570) (#573) (#581)
- `js-yaml` 5.3.0 → 5.5.1 (#528) (#531) (#544) (#549) (#581)
- `conventional-commits-parser` 7.1.2 → 7.1.5 (#544) (#563) (#581)
- `@octokit/plugin-paginate-rest` 15.0.0 → 16.0.0 (#540)
- `@octokit/core` 7.0.7 → 7.0.8 (#528)
- `@octokit/request-error` 7.1.1 → 7.1.2 (#528)
- `p-limit` 7.3.1 → 7.3.3 (#528) (#534)
- `undici` 6.28.0 → 6.29.2 (#538) (#557) (#581)
- `brace-expansion` 5.0.9 → 5.1.4 (#542) (#581)

**GitHub Actions** (CI only)

- `github/codeql-action` 4.37.7 → 4.39.5 (#519) (#532) (#535) (#537) (#546) (#550) (#552) (#561) (#568) (#575)
- `SonarSource/sonarqube-scan-action` 8.2.1 → 8.5.1 (#535) (#541) (#555) (#561) (#566) (#575)
- `actions/create-github-app-token` 3.2.0 → 3.4.0 (#550) (#568)
- `actions/setup-node` 7.0.0 → 7.2.0 (#546) (#581)
- `peter-evans/create-pull-request` 8.1.1 → 8.1.3 (#561) (#566)
- `actions/upload-artifact` 7.0.1 → 7.0.2 (#546)
- Added `actions/download-artifact` 8.0.2 and `actions/upload-code-coverage` 1.4.4 (#581)

**Development**

- `@biomejs/biome` 2.5.8 → 2.6.10 (#528) (#530) (#533) (#539) (#551) (#553) (#562) (#565) (#572) (#581)
- `vitest` and `@vitest/coverage-v8` 4.1.10 → 5.1.2 (#528) (#533) (#536) (#539) (#548) (#562) (#572)
- `@types/node` 24.13.3 → 24.19.4 (#528) (#533) (#536) (#539) (#545) (#572)
- `openai` 7.4.0 → 7.71.0 (#528) (#530) (#533) (#536) (#539) (#545) (#548) (#551) (#553) (#562) (#565) (#572) (#581)
- `tsx` 4.23.12 → 4.23.15 (#528) (#536)
- `@octokit/types` 17.0.0 → 18.0.0 (#528)
- `source-map-js` 1.2.1 → 1.3.0 (#543) (#581)
- Removed: `prettier`, `textlint` and its two rule packages (#581), `@octokit/webhooks-types` (#584)
- Updated earlier in the cycle and no longer installed: `prettier` (#533) (#536) (#545) (#565), `textlint` (#571) (#572), `@modelcontextprotocol/server` (#547) (#571), `fast-uri` (#528) (#556)

---

### 📌 Upgrade Notes

This release is backward compatible. No inputs were removed or renamed, `analyze-pr-title` is opt-in, and the action still runs on `node24`. One change is visible without opting in: the Release Plan comment now footnotes a version that fell back to `default-semver-level`.

###### Full Changelog: https://github.com/techpivot/terraform-module-releaser/compare/v2.2.1...v2.3.0
