---
title: "agent-trace eval"
date: 2027-01-02 00:09:34 +00:00
tags:
  - "Siddhant-K-code"
  - GitHub Actions
draft: false
repo: "https://github.com/Siddhant-K-code/agent-trace"
marketplace: "https://github.com/marketplace/actions/agent-trace-eval"
version: "v0.164.0"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "This GitHub Action records and reviews the session of a coding agent by creating local files, then analyzing these recordings to provide insights on pull requests. It posts findings on the pull request, writes evidence packets, and categorizes lines based on review status."
---


Version updated for **https://github.com/Siddhant-K-code/agent-trace** to version **v0.164.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agent-trace-eval) to find the latest changes.

## Action Summary

This GitHub Action records and reviews the session of a coding agent by creating local files, then analyzing these recordings to provide insights on pull requests. It posts findings on the pull request, writes evidence packets, and categorizes lines based on review status.

## What's Changed

## What's Changed
* fix(apply): refuse unclosed quotes, aliases and tags in config values by @ppcvote in https://github.com/Siddhant-K-code/agent-trace/pull/1075
* fix(cost): enforce ASCII finite durations and trailing Z/z in parse_since by @pritpatel2412 in https://github.com/Siddhant-K-code/agent-trace/pull/1078
* Explain incomplete checks locally before sharing a report by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/1065
* feat(export): write a session as a task to run again (--format task) by @nabeelbaghoor in https://github.com/Siddhant-K-code/agent-trace/pull/1066
* fix(cognitive-debt): tell the session's own changes and merge subjects apart by @nabeelbaghoor in https://github.com/Siddhant-K-code/agent-trace/pull/1061
* fix(config): end config lines only at CRLF, CR and LF, as YAML does by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/1081
* test(working-tree): cover links in the repository check at session end by @nabeelbaghoor in https://github.com/Siddhant-K-code/agent-trace/pull/1083
* fix(config): skip a leading byte order mark and split SKILL.md frontmatter as YAML does by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/1084
* docs(agents): correct the VS Code, MCP and plugin pages and cover Amp trailers by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/1086
* docs(review): walk through a local review and say what each finding asks by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/1087
* docs(commands): match export and the labs commands to main by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/1089
* docs(commands): check the reference from review through pr-comment against main by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/1088
* docs: match the README, plugin skill, skills, compliance, report and release pages to main by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/1091
* docs(capture): document the trace fields, upgrading and removal, and fix the setup pages by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/1090
* docs(server): check the collector, push, security, telemetry and OTLP pages against main by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/1092
* fix(hooks): drop unusable payloads and keep the active-session fallback to its own agent and directory by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/1093
* fix(cli): fail closed on named config, rules and pattern files by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/1094
* fix(dry-run): make push and pr-comment previews match a real run by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/1096
* fix(files): keep the identity key private and stop setup and policy replacing user files by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/1097
* release: 0.164.0 by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/1098


**Full Changelog**: https://github.com/Siddhant-K-code/agent-trace/compare/v0.163.0...v0.164.0

## Upgrade notes

- Config files with U+000B, U+000C, U+001C to U+001E, NEL, U+2028 or U+2029 anywhere, even in a comment, are now refused with the line number (#1081)
- `apply` and `config-diff` exit 1 on an unclosed quote, or a value starting with `&`, `*` or `!`, in `workspaces`, `identities`, `team_budgets` or `rbac` (#1075)
- `export --format task` refuses a `--commits` range that does not start at the session's start commit, and names the range that works (#1066)
- A `.agent-strace.yaml`, `.agent-evals.yaml` or anonymize rules file starting with a byte order mark now applies its first block; check it first (#1084)
- A hook run by hand without a session ID now records only into a session the same agent started in the same directory (#1093)
- `retention clean --config FILE` exits 2 and deletes nothing when FILE is missing, unreadable or not UTF-8, instead of using the project policy (#1094)
- `export --anonymize-config FILE` exits 1 when FILE is missing, unreadable, not UTF-8 or holds no valid rule, or without `--anonymize` (#1094)
- `mcp-scan` without `--session` exits 1 when a session is not read in full, so a store with one corrupt session now fails CI (#1094)
- `mcp-scan --patterns FILE` exits 1 when FILE is missing, unreadable, not UTF-8 or has a line that is not a valid regex (#1094)
- `push --dry-run` exits 1 with the push's `Error:` line when `AGENT_STRACE_PUSH=0` or `push.enabled: false` turns uploads off (#1096)
- `pr-comment --dry-run` sends no request: with `--ci-checks` it says CI was not read, and a merge queue job links sessions by changed files (#1096)
- The login notice names `opencode_shell_ref`. What is sent is unchanged, and saved logins are not asked again (#1096)
- `policy generate` keeps a file it replaces as `FILE.agent-strace.bak` and names it on stderr; each run replaces that backup (#1097)
- `setup --cli cursor` and `--cli all` merge into `.cursor/hooks.json`, and exit 1 writing nothing when it is not valid JSON (#1097)
- `identity show`, `sign` and `verify` exit 1 on an identity file they cannot read, instead of replacing its key (#1097)
- On POSIX, `identity` sets `~/.agent-trace/identity.json` to 0600 and its folder to 0700; `auth login` sets `~/.agent-strace` to 0700 (#1097)
- `identity sign --agent-name` now saves the name on an identity that has none, so `identity show` and later signatures use it (#1097)

