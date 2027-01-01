---
title: agent-trace eval
date: 2027-01-01 10:40:26 +00:00
tags:
  - Siddhant-K-code
  - GitHub Actions
draft: false
repo: https://github.com/Siddhant-K-code/agent-trace
marketplace: https://github.com/marketplace/actions/agent-trace-eval
version: v0.163.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The `agent-trace` GitHub Action records and reviews a coding agent's session, providing detailed reports on what was reviewed versus not and which lines are part of cognitive debt. It helps ensure that pull requests receive adequate code review.
---


Version updated for **https://github.com/Siddhant-K-code/agent-trace** to version **v0.163.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agent-trace-eval) to find the latest changes.

## Action Summary

The `agent-trace` GitHub Action records and reviews a coding agent's session, providing detailed reports on what was reviewed versus not and which lines are part of cognitive debt. It helps ensure that pull requests receive adequate code review.

## What's Changed

## What's Changed
* fix(mcp-scan): refuse an invalid --since and read dates that end in Z by @speto2 in https://github.com/Siddhant-K-code/agent-trace/pull/1068
* feat(review): show timing, diff size and reviewer activity for approvals by @WhiteSailLabs in https://github.com/Siddhant-K-code/agent-trace/pull/986
* feat(review): report session network destinations, uploads, and alerts (#846) by @henrymeihao in https://github.com/Siddhant-K-code/agent-trace/pull/1046
* test(entry): patch the hook cli.main calls and give hook tests an empty stdin by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/1070
* docs(server): say the collector redacts stored events and session metadata by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/1074
* release: 0.163.0 by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/1080

## New Contributors
* @speto2 made their first contribution in https://github.com/Siddhant-K-code/agent-trace/pull/1068
* @henrymeihao made their first contribution in https://github.com/Siddhant-K-code/agent-trace/pull/1046

**Full Changelog**: https://github.com/Siddhant-K-code/agent-trace/compare/v0.162.0...v0.163.0

## Upgrade notes

- The change record gains a top-level `network` key, `null` without network activity, so every record's `record_sha256` changes once (#1046)
- 0.162.0 and earlier exit 2 on a `review.network` block in `.agent-strace.yaml`. Upgrade every runner before adding it (#1046)
- `review` may run one `git config` and read `.mcp.json` (up to 256 KiB) in the review checkout to resolve a session's remotes and MCP hosts (#1046)
- With `review-approvals` on, the action reads the PR timeline and up to ten commit comparisons, which can need `contents: read` (#986)
- `mcp-scan --since` now exits 1 on a value it cannot read, such as `bogus` or `2w`, and `0d` no longer selects every session (#1068)

