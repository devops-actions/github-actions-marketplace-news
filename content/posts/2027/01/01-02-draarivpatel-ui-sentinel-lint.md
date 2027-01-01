---
title: sentinel-lint
date: 2027-01-01 02:00:53 +00:00
tags:
  - draarivpatel-ui
  - GitHub Actions
draft: false
repo: https://github.com/draarivpatel-ui/sentinel-lint
marketplace: https://github.com/marketplace/actions/sentinel-lint
version: v0.22.0
dependentsNumber: "3"
actionType: Composite
actionSummary: |
  Sentinel-lint automates security testing across various configuration files, including GitHub Actions and GitLab CI pipelines. It identifies and reports security mistakes in code configurations such as credentials, API keys, and secrets stored locally. The tool provides 103 security rules and can scan offline without runtime dependencies, helping developers catch vulnerabilities before they impact deployments.
---


Version updated for **https://github.com/draarivpatel-ui/sentinel-lint** to version **v0.22.0**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sentinel-lint) to find the latest changes.

## Action Summary

Sentinel-lint automates security testing across various configuration files, including GitHub Actions and GitLab CI pipelines. It identifies and reports security mistakes in code configurations such as credentials, API keys, and secrets stored locally. The tool provides 103 security rules and can scan offline without runtime dependencies, helping developers catch vulnerabilities before they impact deployments.

## What's Changed

**GitLab tokens, credentials left in `.git/config`, two new rules, 103 in all, and `fileTypes` for files with unusual names**

**It knows GitLab's tokens.** `repo/hardcoded-token` reports the token prefixes that GitLab documents, such as `glpat-`, `gldt-` and `glrt-`, in the classic and the longer form. Before, a leaked GitLab token was not seen. The job token of GitLab CI is left out because it ends with its job (#323).

**It reads the `.git/config` of the scanned folder.** A clone made with a password in the address, or with an `Authorization` header, keeps that credential there in plain text. Shapes that GitHub, GitLab and Azure Pipelines leave there by themselves are only informational, so a healthy build stays green. The value is never printed, and no other file under `.git` is read (#323, #324).

**A new rule for Python requirements.** `supply-chain/pip-http-requirement` (CWE-319) reports a requirement in `requirements*.txt` or `constraints*.txt` that downloads a package over plain `http://`. The rule is a warning. Thanks to @felixotieno1011-art (#321, closes #302).

**A new rule for jobs without a time limit.** `actions/missing-timeout-minutes` (CWE-770) points at a workflow job that has no `timeout-minutes` on the job or on every step. Such a job can hang for up to six hours. The rule is informational (#317).

**Files with unusual names.** The new `fileTypes` setting says what a file is, for example `"deploy/*.k8s": "kubernetes"`, so the rules of that kind read it too. Files that are recognized by their name work as before (#322).

**`--fix` repairs two more kinds of findings.** An `actions/github-script` expression that is the whole text of one JavaScript string becomes a `process.env` read, and an unquoted pull request branch name from a step's `env:` gets its quotes. Everything unclear is left alone (#316).

**Before you update**

Most repositories get new informational findings from `actions/missing-timeout-minutes`. They fail a build only where the threshold is `info` (`failOn: "info"`, or `fail-on: low` in the Action). A clone with a password in its remote address, a committed GitLab token or a requirement on plain HTTP gets a new finding that does fail a build. Findings of the new rules show up once more in a baseline.

**Known limits**

Files that `.git/config` includes are not followed, and neither are credential helper files. GitLab token forms without a prefix are not known. What else is not looked at is in [docs/rules.md](https://github.com/draarivpatel-ui/sentinel-lint/blob/v0.22.0/docs/rules.md). The [changelog](https://github.com/draarivpatel-ui/sentinel-lint/blob/v0.22.0/CHANGELOG.md) has every change.

```yaml
- uses: draarivpatel-ui/sentinel-lint@v0.22.0
```

```sh
npx sentinel-lint@0.22.0 scan .
```

AI tools helped prepare this release.

