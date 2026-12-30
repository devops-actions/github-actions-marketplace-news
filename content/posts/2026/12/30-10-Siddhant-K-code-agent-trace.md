---
title: agent-trace eval
date: 2026-12-30 10:35:29 +00:00
tags:
  - Siddhant-K-code
  - GitHub Actions
draft: false
repo: https://github.com/Siddhant-K-code/agent-trace
marketplace: https://github.com/marketplace/actions/agent-trace-eval
version: v0.159.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The action records a coding agent's session as local files and then reads that recording to summarize findings, share evidence packets, and analyze cognitive debt. It supports reviewing pull requests by posting findings on the PR and sharing privacy-minimized evidence.
---


Version updated for **https://github.com/Siddhant-K-code/agent-trace** to version **v0.159.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agent-trace-eval) to find the latest changes.

## Action Summary

The action records a coding agent's session as local files and then reads that recording to summarize findings, share evidence packets, and analyze cognitive debt. It supports reviewing pull requests by posting findings on the PR and sharing privacy-minimized evidence.

## What's Changed

AgentTrace 0.159.0 helps you check what survived redaction. Give repeated identifiers consistent labels in a local export, inspect the evidence for each tool call and opt in to two metadata hints without retaining commands or output.

- Preview a local tagging policy with `agent-strace export SESSION_ID --anonymize --relative-tags tags.json --dry-run`. Numbering resets with each export. Check outcomes on the original recording first because replacing text may change how a command parses. Unmatched text and structural identifiers may still identify people. Review the output before sharing. [Example policy](https://github.com/Siddhant-K-code/agent-trace/blob/v0.159.0/docs/security.md#number-repeated-identifiers) (#1043)
- Run `agent-strace health SESSION_ID --tool-evidence` to see which calls have a recorded result or error, which links are ambiguous and where a reply is missing. A linked result alone cannot prove success. (#1044)
- Set `AGENT_STRACE_METADATA_FACTS=tests,truncation` to retain optional test-command and output-cut indicators during metadata-only capture or push. Existing defaults stay unchanged. (#1045)
- Use `cognitive-debt --outcome-days 14` to follow changes after merge. Lint, compaction and team reports now recognize more write tools and exclude dry runs. (#1037, #1047)

## What's Changed
* feat(cognitive-debt): report what happened to a session's lines after merge by @nabeelbaghoor in https://github.com/Siddhant-K-code/agent-trace/pull/1037
* test,docs(eval): apply review follow-ups from #1038 by @Zhangpingui in https://github.com/Siddhant-K-code/agent-trace/pull/1042
* feat(metadata): keep optional test and truncation hints after redaction by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/1045
* feat(health): show which tool calls have a recorded reply by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/1044
* feat(export): keep repeated identifiers distinct with opt-in relative tags by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/1043
* fix(lint): count every write tool in no-output, compaction and the team report by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/1047
* release: 0.159.0 by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/1048


**Full Changelog**: https://github.com/Siddhant-K-code/agent-trace/compare/v0.158.0...v0.159.0

