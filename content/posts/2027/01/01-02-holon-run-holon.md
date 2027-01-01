---
title: Holon Solve
date: 2027-01-01 02:45:26 +00:00
tags:
  - holon-run
  - GitHub Actions
draft: false
repo: https://github.com/holon-run/holon
marketplace: https://github.com/marketplace/actions/holon-solve
version: v0.65.0
dependentsNumber: "2"
actionType: Composite
actionSummary: |
  Holon is an open-source workbench for solo developers and one-person companies. It allows users to run their own always-on AI team by delegating tasks, organizing them as explicit Work items, and providing a local-first, event-driven Rust agent runtime. The tool supports TUI and Web GUI interaction modes, enables task delegation and collaboration through roles and subagents, and maintains work continuity even after disconnection or client closure.
---


Version updated for **https://github.com/holon-run/holon** to version **v0.65.0**.

- This action is used across all versions by **2** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/holon-solve) to find the latest changes.

## Action Summary

Holon is an open-source workbench for solo developers and one-person companies. It allows users to run their own always-on AI team by delegating tasks, organizing them as explicit Work items, and providing a local-first, event-driven Rust agent runtime. The tool supports TUI and Web GUI interaction modes, enables task delegation and collaboration through roles and subagents, and maintains work continuity even after disconnection or client closure.

## What's Changed

## Changes since v0.64.0

Release `v0.65.0` at `bccc178a0af1` contains 107 pull requests and 6 direct commits since `v0.64.0`. [Full comparison](https://github.com/holon-run/holon/compare/v0.64.0...v0.65.0)

### Features

- feat(mcp): keep a redacted rejection message in subscription last_error ([#5945](https://github.com/holon-run/holon/pull/5945))
- feat(inbox): expand connector follow templates into scoped subscriptions ([#5961](https://github.com/holon-run/holon/pull/5961))
- feat(acp): add built-in DSH, Codex and Claude Code harness profiles ([#5967](https://github.com/holon-run/holon/pull/5967))
- feat(connectors): show catalog-level service logos ([#6012](https://github.com/holon-run/holon/pull/6012))
- feat(connectors): add Todoist hosted MCP package with oauth auth support ([#6014](https://github.com/holon-run/holon/pull/6014))
- feat(connectors): support OAuth Device Code authorization during package setup ([#6021](https://github.com/holon-run/holon/pull/6021))
- feat(mcp): upgrade uxc-mcp 0.25 and keep open-phase rejection message ([#6025](https://github.com/holon-run/holon/pull/6025))
- feat(connectors): add Grafana MCP and Microsandbox MCP packages ([#6033](https://github.com/holon-run/holon/pull/6033))
- feat(web): select the execution driver when creating an agent ([#6031](https://github.com/holon-run/holon/pull/6031))
- feat(cli/oauth): default MCP OAuth scopes to discovered scopes_supported ([#6036](https://github.com/holon-run/holon/pull/6036))
- feat(connectors): add Weibo MCP connector package ([#6059](https://github.com/holon-run/holon/pull/6059))
- feat(runtime,cli): converge post-admission agent deletions and full-state force takeover ([#6037](https://github.com/holon-run/holon/pull/6037))
- feat(provider): add built-in martllm provider ([#6061](https://github.com/holon-run/holon/pull/6061))
- feat(storage): add v160 tool_executions cache-header covering index ([#6072](https://github.com/holon-run/holon/pull/6072))
- feat(connectors): add Readwise hosted MCP package ([#6073](https://github.com/holon-run/holon/pull/6073))
- feat: support principal-bound remote agent messages and invocations ([#6071](https://github.com/holon-run/holon/pull/6071))
- feat(connectors): publish weibo 0.1.1 with auth.deviceCode metadata ([#6074](https://github.com/holon-run/holon/pull/6074))
- feat: allow default peer communication across local agent trees ([#6108](https://github.com/holon-run/holon/pull/6108))
- feat(server,http): distinguish request-body read timeouts/disconnects from malformed JSON in extract_json ([#6113](https://github.com/holon-run/holon/pull/6113))

### Fixes

- fix(runtime): use audit append order for deletion repair replay ([#5944](https://github.com/holon-run/holon/pull/5944))
- fix(build): apply HOLON_PKG_VERSION_OVERRIDE to daemon product versions ([#5949](https://github.com/holon-run/holon/pull/5949))
- fix(runtime): allow clean linked worktree removal with shared Git stashes ([#5951](https://github.com/holon-run/holon/pull/5951))
- fix(web): leave a space after agent completion ([#5953](https://github.com/holon-run/holon/pull/5953))
- fix(acp): normalize legacy model tiers during session selection ([#5962](https://github.com/holon-run/holon/pull/5962))
- fix: settle bound interruptions without resident history and prevent unsafe redispatch ([#5964](https://github.com/holon-run/holon/pull/5964))
- fix(runtime): stop pre-send soft-trigger checks after Stage 1 when output headroom holds ([#5968](https://github.com/holon-run/holon/pull/5968))
- fix(runtime): wait boundedly for pending reconciliation during bootstrap ([#5966](https://github.com/holon-run/holon/pull/5966))
- fix(inbox): stop body-less control DELETEs from resetting the unix socket ([#5970](https://github.com/holon-run/holon/pull/5970))
- fix(release): generate stable release notes from the tag's own commit window ([#5972](https://github.com/holon-run/holon/pull/5972))
- fix(runtime): prioritize output_limit_recovery ahead of deferred report protocols ([#5969](https://github.com/holon-run/holon/pull/5969))
- fix(inbox): forward request body hints and relax the body-less DELETE test ([#5973](https://github.com/holon-run/holon/pull/5973))
- fix(runtime): restore delivery recovery and align compaction tests with output headroom ([#5974](https://github.com/holon-run/holon/pull/5974))
- fix(workspace): index checkout paths and project usage once per workspace ([#5980](https://github.com/holon-run/holon/pull/5980))
- fix(acp): serialize empty mcpServers array in session params ([#5987](https://github.com/holon-run/holon/pull/5987))
- fix(acp): exclude the active workspace from the single-root check ([#5988](https://github.com/holon-run/holon/pull/5988))
- fix(acp): keep sanitized RPC details and omit auth help on non-auth errors ([#5991](https://github.com/holon-run/holon/pull/5991))
- fix(mcp): recover live-only exclusive push after stream cursor expiry ([#5999](https://github.com/holon-run/holon/pull/5999))
- fix(runtime): release task results when provider recovery loses its consumer ([#5997](https://github.com/holon-run/holon/pull/5997))
- fix(acp): exclude active workspace from single-root additional directories ([#6002](https://github.com/holon-run/holon/pull/6002))
- fix: allow expanding truncated operator messages in the web timeline ([#6006](https://github.com/holon-run/holon/pull/6006))
- fix(cli): accept a registration-only redirect URI for device code OAuth login ([#6009](https://github.com/holon-run/holon/pull/6009))
- fix(web): confirm direct connector access before reporting a successful binding ([#6010](https://github.com/holon-run/holon/pull/6010))
- fix(runtime): schedule an independent review after non-replayable startup interruptions ([#6011](https://github.com/holon-run/holon/pull/6011))
- fix(runtime): finish stalled cleanup for sealed deleted agent IDs ([#6013](https://github.com/holon-run/holon/pull/6013))
- fix: remove the duplicate listing from connector directories ([<d4dd0c8>](https://github.com/holon-run/holon/commit/d4dd0c8e238f31718e721dc5460fbac6bb1d0019))
- fix(runtime): admit oversized routed replies by reference and publish rejection audits ([#6020](https://github.com/holon-run/holon/pull/6020))
- fix(runtime): allow sealed cleanup finish with legacy job metadata ([#6027](https://github.com/holon-run/holon/pull/6027))
- fix(mcp): upgrade uxc-mcp to 0.26.0 so slow stdio servers keep the modern protocol ([#6038](https://github.com/holon-run/holon/pull/6038))
- fix(release): decouple macOS assets from release publication ([<c057fc3>](https://github.com/holon-run/holon/commit/c057fc3e08cffc0c418ec0403fda49b5052068c7))
- fix: reuse strict workspace usage inputs during agent deletion handoff ([#6051](https://github.com/holon-run/holon/pull/6051))
- fix(context): classify interrupted superseded references and deduplicate cross-turn WARNs ([#6053](https://github.com/holon-run/holon/pull/6053))
- fix: index recent agent evidence and scope WorkItem tool reads to the current turn ([#6057](https://github.com/holon-run/holon/pull/6057))
- fix(runtime): classify supervised invocation diagnostic persistence and bound retries ([#6052](https://github.com/holon-run/holon/pull/6052))
- fix(http): classify timer create validation errors and report post-commit failures ([#6060](https://github.com/holon-run/holon/pull/6060))
- fix(runtime): purge sealed-ID lifecycle audits in finish_deleted_cleanup ([#6064](https://github.com/holon-run/holon/pull/6064))
- fix(runtime): settle suppressed task results and fence empty recovery turns ([#6062](https://github.com/holon-run/holon/pull/6062))
- fix: bound input evidence selector reads across snapshot reloads ([#6063](https://github.com/holon-run/holon/pull/6063))
- fix(connectors): upgrade uxc-mcp to 0.27.0 for server/discover Legacy fallback ([#6065](https://github.com/holon-run/holon/pull/6065))
- fix(server): use route-aware large payload warning thresholds ([#6066](https://github.com/holon-run/holon/pull/6066))
- fix: use the remote operator session for prompts and retain caller provenance ([#6067](https://github.com/holon-run/holon/pull/6067))
- fix(oauth): support device_code DCR response_types and official package deviceCode fallback ([#6068](https://github.com/holon-run/holon/pull/6068))
- fix(runtime): prevent pending Inbox wakes from starving behind Normal input ([#6082](https://github.com/holon-run/holon/pull/6082))
- fix(api): preserve redacted state read diagnostics for each waiter ([#6090](https://github.com/holon-run/holon/pull/6090))
- fix(runtime): resolve lib-a scoped input evidence and scheduling regressions ([#6091](https://github.com/holon-run/holon/pull/6091))
- fix(runtime): preserve NeedsAttention stop on non-force CleanupRepair legacy worktrees ([#6096](https://github.com/holon-run/holon/pull/6096))
- fix: skip identical derived domain publications on bootstrap ([#6106](https://github.com/holon-run/holon/pull/6106))
- fix(models): promote openai/gpt-6.3-astra with image_generation enabled ([#6117](https://github.com/holon-run/holon/pull/6117))
- fix(runtime): gate image tool on callable routes ([#6120](https://github.com/holon-run/holon/pull/6120))
- fix: preserve image generation response parsing ([#6122](https://github.com/holon-run/holon/pull/6122))

### Performance

- perf(runtime-db): skip startup backups for fully backward-compatible migrations ([#5942](https://github.com/holon-run/holon/pull/5942))
- perf(workspace): batch multi-root usage snapshots and index active agent_states ([#5963](https://github.com/holon-run/holon/pull/5963))
- perf(workspace): share read-only git display cache and omit tombstones by default ([#6004](https://github.com/holon-run/holon/pull/6004))
- perf(runtime): avoid transitive Turn/ToolExecution closure walk in task_result_recovery (#6101) ([#6104](https://github.com/holon-run/holon/pull/6104))

### Other changes

- docs: sync site for v0.64.0-beta.20261226 ([#5946](https://github.com/holon-run/holon/pull/5946))
- chore: bump version to 0.65.0 for beta train ([#5952](https://github.com/holon-run/holon/pull/5952))
- docs: sync site for v0.64.0 stable release ([#5971](https://github.com/holon-run/holon/pull/5971))
- docs(models): 2026-12-27 catalog maintenance review (no route changes) ([#5975](https://github.com/holon-run/holon/pull/5975))
- test(runtime): wait for the private child summary before checking model selection ([#5976](https://github.com/holon-run/holon/pull/5976))
- refactor(provider): keep transient backoff local and recheck parked work on restart ([#5978](https://github.com/holon-run/holon/pull/5978))
- docs: sync website docs for v0.65.0-beta.20261227 ([#5982](https://github.com/holon-run/holon/pull/5982))
- chore(connectors): upgrade AgentInbox MCP connector packages to 0.3.0 ([#5989](https://github.com/holon-run/holon/pull/5989))
- chore(connectors): add AgentInbox WeCom MCP connector (wecom 0.1.0) ([#5995](https://github.com/holon-run/holon/pull/5995))
- docs: move beta-train 24h gate from demo canary to live holon node ([#5996](https://github.com/holon-run/holon/pull/5996))
- chore(connectors): add AgentInbox Gitea MCP connector (gitea 0.1.0) ([#5998](https://github.com/holon-run/holon/pull/5998))
- docs: introduce Holon as an always-on AI team for solo developers and one-person companies ([#6008](https://github.com/holon-run/holon/pull/6008))
- docs: explain how Holon connects tool calls and incoming events ([<5a33caa>](https://github.com/holon-run/holon/commit/5a33caa34b7860f3607e058ef44bc8f5a1649149))
- docs(models): 2026-12-28 catalog maintenance review (no route changes) ([#6015](https://github.com/holon-run/holon/pull/6015))
- docs: document workspace status query flags and OAuth registration redirect URI ([#6016](https://github.com/holon-run/holon/pull/6016))
- docs(website): polish navigation, connector catalog cards, docs indexes, and homepage hero ([#6018](https://github.com/holon-run/holon/pull/6018))
- ci: balance Rust integration shards and keep root snapshots out of standalone selection ([#6022](https://github.com/holon-run/holon/pull/6022))
- docs(website): drop release-example heading above homepage stage ([<5cc2ec3>](https://github.com/holon-run/holon/commit/5cc2ec36c820a636be341419ecc1291c9fd9094d))
- test: checkpoint the offline CLI fixture before comparing SQLite files ([#6023](https://github.com/holon-run/holon/pull/6023))
- docs(website): upgrade homepage product narrative, runtime architecture SVGs, and tool comparison ([#6032](https://github.com/holon-run/holon/pull/6032))
- docs: cover connector package OAuth Device Code and execution driver selection ([#6045](https://github.com/holon-run/holon/pull/6045))
- docs: remove fixed connector counts from both homepages and architecture diagrams ([<b545abe>](https://github.com/holon-run/holon/commit/b545abe4e021372dc8f50f1ced9877d883a4bc22))
- docs: remove the fixed connector count from the homepage template link ([<033a243>](https://github.com/holon-run/holon/commit/033a243fa34088c18f2f1e114f884e4c5aa5a14a))
- chore(models): refresh model catalog for 2026-12-29 ([#6048](https://github.com/holon-run/holon/pull/6048))
- refactor(runtime,storage): add zero-DDL CachedScopedEvidenceReader and Stage 1-2A cache/reader contracts ([#6056](https://github.com/holon-run/holon/pull/6056))
- refactor(runtime): switch cold and loaded prompt preview to CachedScopedEvidenceReader ([#6069](https://github.com/holon-run/holon/pull/6069))
- refactor(runtime): decouple scheduler and queue-claim planning from ResidentInputEvidence ([#6078](https://github.com/holon-run/holon/pull/6078))
- refactor(runtime): decouple recovery, birth_after, and settlement reads from ResidentInputEvidence ([#6080](https://github.com/holon-run/holon/pull/6080))
- refactor(runtime): switch hot Admission and Execution context to single-layer reader ([#6081](https://github.com/holon-run/holon/pull/6081))
- chore(models): refresh model catalog for 2026-12-30 ([#6092](https://github.com/holon-run/holon/pull/6092))
- ci: give lib-a and lib-b full-sweep shards bounded job timeouts (#6094) ([#6095](https://github.com/holon-run/holon/pull/6095))
- refactor(runtime,storage): retire closed-world ResidentInputEvidence and sync glue ([#6085](https://github.com/holon-run/holon/pull/6085))
- test(runtime): compare issue4800 write-lock holds within the callback window ([#6098](https://github.com/holon-run/holon/pull/6098))
- docs: sync website docs for v0.65.0-beta.20261230 ([#6100](https://github.com/holon-run/holon/pull/6100))
- test(runtime,http): isolate fixture default agent identity from HOLON_AGENT_ID ([#6105](https://github.com/holon-run/holon/pull/6105))
- test(http): stabilize state_owned_failure_is_redacted_and_correlated_per_waiter ([#6110](https://github.com/holon-run/holon/pull/6110))
- test(mcp): capture pre-restart poll baseline after host shutdown ([#6112](https://github.com/holon-run/holon/pull/6112))
- docs: sync website for v0.65.0-beta.20261231 ([#6118](https://github.com/holon-run/holon/pull/6118))
- chore(models): retire expired qianfan models for 2026-12-31 ([#6119](https://github.com/holon-run/holon/pull/6119))
- docs: clarify 415 supported JSON media types ([#6121](https://github.com/holon-run/holon/pull/6121))

Supported binary assets for this release are Linux amd64, macOS amd64, macOS arm64, and Android. The macOS app DMG is a universal binary supporting both x86_64 and arm64. The Linux amd64 binary supports Ubuntu 22.04 or newer (glibc 2.35 or newer). The signed Android APK requires Android 8.0 (API 26) or newer; the AAB is for store submission, not direct installation.

## Install

Android:

Download [`holon-android-v0.65.0.apk`](https://github.com/holon-run/holon/releases/download/v0.65.0/holon-android-v0.65.0.apk) on your device and allow installation from the download source. Future official APKs use the same signing identity and upgrade in place. Existing debug-signed installations require a one-time reinstall; uninstalling removes their local sessions, drafts, and outbox.

Homebrew:

```bash
brew tap holon-run/tap
brew install holon
```

Direct binary:

```bash
curl -L "https://github.com/holon-run/holon/releases/download/v0.65.0/holon-linux-amd64.tar.gz" | tar -xz
chmod +x holon
./holon --help
```

Replace `holon-linux-amd64.tar.gz` with `holon-darwin-amd64.tar.gz` or `holon-darwin-arm64.tar.gz` on macOS.

Docker:

```bash
docker pull ghcr.io/holon-run/holon:0.65.0
```

