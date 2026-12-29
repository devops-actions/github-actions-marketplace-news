---
title: agent-trace eval
date: 2026-12-29 11:55:13 +00:00
tags:
  - Siddhant-K-code
  - GitHub Actions
draft: false
repo: https://github.com/Siddhant-K-code/agent-trace
marketplace: https://github.com/marketplace/actions/agent-trace-eval
version: v0.156.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **Summary:**
  The `agent-trace` GitHub Action records a coding agent's session as local files and provides detailed reports on review posts, evidence sharing, and cognitive debt. It reads these recordings to help maintain code quality and ensure thorough reviews are conducted. The action is used by Meta, ByteDance, Zama.ai, and others to monitor and improve the codebase efficiently.
---


Version updated for **https://github.com/Siddhant-K-code/agent-trace** to version **v0.156.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agent-trace-eval) to find the latest changes.

## Action Summary

**Summary:**
The `agent-trace` GitHub Action records a coding agent's session as local files and provides detailed reports on review posts, evidence sharing, and cognitive debt. It reads these recordings to help maintain code quality and ensure thorough reviews are conducted. The action is used by Meta, ByteDance, Zama.ai, and others to monitor and improve the codebase efficiently.

## What's Changed

## What’s new

- Opt in to automatic metadata uploads for new hook sessions at login or with `agent-strace push on --all`. This includes future projects. Upgrading alone never opts you in.
- Exclude a project by running `agent-strace push off` in its working directory before recording. Stop automatic uploads everywhere with `agent-strace push off --all`.
- Review older recordings across repositories with `agent-strace push --discover DIR`. Preview the selected metadata with `agent-strace push --all --dry-run --show` before sending it manually.
- Set a minimum retention age, protect individual recordings from cleanup and anonymize more forms of host names, user names and home paths.

See [upload setup](https://github.com/Siddhant-K-code/agent-trace/blob/v0.156.0/docs/setup.md#upload-sessions-across-repositories) and [compatibility with existing upload records](https://github.com/Siddhant-K-code/agent-trace/blob/v0.156.0/docs/push-files.md#upgrading-from-01550-and-earlier-and-going-back).

## What's Changed
* fix(health): treat omitted hook settings as not comparable by @MikeFTV in https://github.com/Siddhant-K-code/agent-trace/pull/1010
* ci: bump actions/upload-pages-artifact from 5.0.0 to 5.0.1 in the github-actions group by @dependabot[bot] in https://github.com/Siddhant-K-code/agent-trace/pull/1021
* ci: bump the pip group in /.github/requirements with 5 updates by @dependabot[bot] in https://github.com/Siddhant-K-code/agent-trace/pull/1022
* feat(retention): enforce a minimum age and record session holds by @WhiteSailLabs in https://github.com/Siddhant-K-code/agent-trace/pull/983
* fix(review): resolve shared test paths within the recorded package by @WhiteSailLabs in https://github.com/Siddhant-K-code/agent-trace/pull/984
* fix(anonymize): match the host name and home directory on word boundaries by @ZweeTy23 in https://github.com/Siddhant-K-code/agent-trace/pull/978
* fix(review): exclude nested Vitest suite headings from named tests by @sep-zxy in https://github.com/Siddhant-K-code/agent-trace/pull/1004
* fix(push): settle mixed local and streamed sessions by exact count by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/1012
* Offer automatic metadata uploads for new hook sessions across projects by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/1026
* fix(anonymize): replace host names, user names and home paths in more forms by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/1030
* release: 0.156.0 by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/1028

## New Contributors
* @MikeFTV made their first contribution in https://github.com/Siddhant-K-code/agent-trace/pull/1010
* @ZweeTy23 made their first contribution in https://github.com/Siddhant-K-code/agent-trace/pull/978

**Full Changelog**: https://github.com/Siddhant-K-code/agent-trace/compare/v0.155.0...v0.156.0
