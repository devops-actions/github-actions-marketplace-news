---
title: Setup deja
date: 2026-12-30 18:50:18 +00:00
tags:
  - vshulcz
  - GitHub Actions
draft: false
repo: https://github.com/vshulcz/deja-vu
marketplace: https://github.com/marketplace/actions/setup-deja
version: v0.27.0
dependentsNumber: "6"
actionType: Composite
actionSummary: |
  This GitHub Action automates the process of leveraging local memory to improve productivity by reusing past sessions and results across different coding agents. It solves problems related to inefficient knowledge transfer between agents, reduces LLM calls, and enhances collaboration among developers working with various AI models like Claude, Codex, OpenCode, and more. The action provides features such as cross-agent handoff, encrypted SSH sync, and local inverted indexing to optimize the use of session logs for efficient coding tasks.
---


Version updated for **https://github.com/vshulcz/deja-vu** to version **v0.27.0**.

- This action is used across all versions by **6** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-deja) to find the latest changes.

## Action Summary

This GitHub Action automates the process of leveraging local memory to improve productivity by reusing past sessions and results across different coding agents. It solves problems related to inefficient knowledge transfer between agents, reduces LLM calls, and enhances collaboration among developers working with various AI models like Claude, Codex, OpenCode, and more. The action provides features such as cross-agent handoff, encrypted SSH sync, and local inverted indexing to optimize the use of session logs for efficient coding tasks.

## What's Changed

Pi Roam and PI-Desktop harness support (57 coding agents), MCP `show` session
paging with role filtering, Orca `agent-session-domain.db` and `agy-sessions`
store discovery, QoderWork desktop transcript indexing, persistent `deja stats`
caching with cold-directory mtime skips, and privacy, redaction, index
durability, and hook recall fixes across 29 contributors.

### Added

- `pi-roam` (`~/.pi/agent/roam.db` and `$DEJA_PI_ROAM_DB`, from @socaseinpoint, #7019) and `pi-desktop` (`~/.pi/desktop/sessions` and `$DEJA_PI_DESKTOP_ROOT`, from @hawchou1995, #7031) session indexing, bringing the registry to 57 coding agents.
- MCP `show` mode paging through a session's messages in order with `offset`, `limit`, `role`, and UTF-8 continuation offsets, alongside updated `deja show` paging docs (from @Kh05ifr4nD, #6976, #6981).
- Orca `agent-session-domain.db` SQLite store reading (#6924) and per-session `agy-sessions` Antigravity transcript discovery (from @Aylmz0, #6971), plus QoderWork desktop `~/.qoderwork/projects` transcripts, `state.json` sidecars, compaction scanning, and explicit `deja resume` guidance pointing to `deja show` (from @0718lol, #7046, #7056, #7058).

### Changed

- Kept `stats-cache.gob` warm across runs, cached cold source-directory mtimes, and bounded span and record reads across `stats`, `doctor`, `forget`, and `embed` (#7017, #7052, from @Kh05ifr4nD, #6950, #6952, #6953, #7066, and from @hawchou1995, #7062).
- Moved the doctor check runner and linear UTF-8 `ServerPatternMatch` off-switch matchers into `internal/doctor` (from @tadatrolai, #6957, and @yuga-hashimoto, #6958), and refreshed site deletion-safety warnings, `claude purge` guidance, harness counts, and SEO metadata (#7012, #7015).

### Fixed

- Cut hook recall self-echo, duplicate radar hits, and rule-extraction false positives while tightening read-only and cross-project auto-inject guards, contrastive rule and non-environment wall filters, and scoped `gave-up` experience streaming (#6939, #6962, #6972, #7017, and from @trent130, #6933, #6937).
- Enforced `DEJA_EXCLUDE_PROJECTS`, ignore rules, tombstones, client read/project scope, and secret scrubbing across `policy.json`, MCP (`context`, `show`, `handoff`, `resources`, and active-project trailers), hooks (`builtNoteFor`, `missingProgramLine`, `weekUsed`, and direct notes), `stats`, `search`, `friction`, `environment`, `fix`, `rules` (`candidates` and `promote`), `handoff`, `review`, `log --last`, `secrets --scrub`, `unforget`, and prefix or reachable-session checks (from @0718lol, #6988, #6989, #6992, #6996, #6997, #6998, #6999, #7016, #7021, #7022, #7023, #7036, #7037, #7038, #7039, #7041, #7042, #7043, #7044, #7045, #7057, #7059, #7060, #7061), and withheld all stores on every read path when the exclude file is unreadable (from @DevdattaRane, #6926).
- Masked Slack app, GitLab, Shopify, and service tokens, passphrases and signing/encryption keys, secret-store values, `user:password` pairs, name/value and XML secrets, and passwords passed to `openssl`, `ssh-keygen`, `zip`, `keytool`, config/login CLIs, databases, LDAP, and archives in `internal/redact` (from @paulosouza9, #6900, #6927, #6934, #6963, #6977, #6986, #6987, #7020).
- Rolled back interrupted index appends instead of rebuilding from scratch (from @quatrecentdouze, #6932), aborted rebuilds when dropped store sessions cannot be read (from @qelr, #7040), compacted forgotten sessions out of existing indexes (from @trent130, #6970), kept whole tool outputs that fit the byte budget without premature head/tail splitting (from @SamuelZ12, #7070), rejected English pronouns and demonstratives as pivot candidates (from @perdakovich, #6935), shared Russian stop words between `recall` and `search` while trimming Cyrillic sentence dots and scoping discourse stems (from @JuanMCanchala, #7055, and #7067), matched `--project` on segment boundaries (#7001), and counted `--since` calendar days across DST transitions (from @mmy-001, #6994).
- Dropped replaced spans of refused Codex patches in `restore` (from @AyushRajSinghParihar, #7071), kept async assistant messages and stripped app context tags and encrypted `send_message` payloads in Codex rollouts (from @Kh05ifr4nD, #6951, #6975), stripped Orca dispatched-worker preambles in `digest` (from @ts721521, #7069), updated Antigravity token, multi-edit, `exit_code`, sidecar, hook workspace, and coord-brief handling (from @0718lol, #7024, #7025, #7034), tracked tool calls, errors, models, tokens, and sidecars across CodeBuddy, WorkBuddy, CodeArts Desktop, and Claude's PowerShell tool while guarding `piRoamSaid` against negative mention counts (from @0718lol, #7033, #7035, #7047, #7048, #7049, #7050, #7051), and cleared remaining sibling-prefix, case-insensitive extension, and UTF-8 BOM gaps across source readers, compaction, write-back, `vault`, `policy`, `usage`, and `peers` (from @fgyeu, #6920, @tadatrolai, #6964, #6966, @MokiMeow, #6959, and @0718lol, #6978, #6979, #6980, #6982, #6983, #6984).
- Read `git` paths with `-z` and disabled `quotepath` across `review`, `blame`, `moved`, hooks, and TUI so non-ASCII, spaced, and renamed files resolve cleanly (from @Aeriss99, #6965, @0718lol, #6990, #6991, #7000, and @ds0008, #7013), normalized `./` and `../` paths in `restore`, quoted paths in printed `restore` and `blame` commands, and preserved active filters in printed `handoff` commands (from @Denzil10, #7018, #7032, #7063), validated session IDs before locating companions on delete (from @qwist1233-cpu, #7014), and retried Windows file-sharing refusals in `proc` marker tests (#6993).
- Validated complete JSON-RPC request IDs before batch replies, handled bracketed IPv6 SCP remotes and inline SSH comments and preserved current topics across superseded events in `team`, preserved trailing comments when expanding inline JSONC blocks, staged VS Code extension installs while discovering Cargo and Linuxbrew binaries, and preserved the session harness on JetBrains fallback with normalized blame paths (from @AtharvVhanalkar, #6912, #6913, #6914, #6918, #6919, #6969). Kept the selected harness and `--` query separator in Neovim (from @M-Nabeegh, #6921), handled JSON-escaped quoted hook paths with spaces in `doctor` and blank binary settings in Zed (from @beiryu, #6923, #6956), and widened `DEJA_BIN`, `~`, Cargo, Linuxbrew, and execute-bit discovery across `pi`, Raycast, and Hermes (from @JayChauhan2, #6948, #6949, and @MokiMeow, #6960).


## Changelog
### Features
* feat(antigravity): discover Orca per-session agy-sessions stores (#6971) (@Aylmz0)
* feat(hooks,stats): tighten hook hygiene and keep stats cache (#7017)
* feat(mcp): page through a session with show and filter by role (#6981) (@Kh05ifr4nD)
* feat(sources): index PI-Desktop session transcripts (#7031) (@hawchou1995)
* feat(sources): read Pi Roam sessions (#6925) (#7019) (@socaseinpoint)
### Fixes
* fix(blame): disable git quotepath/diff prefix in origin diffs and fix tool-output role in rename detection (#7000) (@0718lol)
* fix(blame): resolve cwd-relative symbols, multiline signatures, and non-ASCII git blame paths (#6990) (@0718lol)
* fix(cli): enforce excluded projects and client scope in reachableSessionCount (#7061) (@0718lol)
* fix(cli): quote the path in the commands restore and blame print (#7018) (@Denzil10)
* fix(cli,index): dedupe hooks, tighten rule/fix noise, unblock stats (#6972)
* fix(codex): drop the replaced span of a patch Codex refused (#7071) (@AyushRajSinghParihar)
* fix(codex): keep async assistant messages in mixed rollouts (#6975) (@Kh05ifr4nD)
* fix(delete): validate session ids before locating companions (#7014) (@qwist1233-cpu)
* fix(digest): strip Orca dispatched-worker preamble (#7069) (@ts721521)
* fix(doctor): handle JSON-escaped quoted hook paths with spaces (#6923) (@beiryu)
* fix(doctor): read sidecar header and record count without loading full files (#6950) (@Kh05ifr4nD)
* fix(embed): resolve drifted semantic hits by session keys instead of reading all records (#6953) (@Kh05ifr4nD)
* fix(environment): enforce excluded projects and client scope in environment walls and remedies (#7059) (@0718lol)
* fix(fix): enforce ignore, exclusion, and client policy filters in ReadFixes and deja fix (#7023) (@0718lol)
* fix(friction): enforce excluded projects and client scope in scanFriction (#7043) (@0718lol)
* fix(handoff): apply handover, visibility, and trust policy filters in filtered selection (#6998) (@0718lol)
* fix(handoff): apply policy filter before wipScan cap in wipSessionFor (#7041) (@0718lol)
* fix(handoff): keep the filters in the printed command (#7032) (@Denzil10)
* fix(hermes): find deja through DEJA_BIN and the usual install paths (#6960) (@MokiMeow)
* fix(hooks): decode quoted commands and check result step in Antigravity coord brief (#7034) (@0718lol)
* fix(hooks): drop out-of-scope gave-up sessions before reading their records (#6937) (@trent130)
* fix(hooks): enforce excluded projects and client scope in builtNoteFor (#7060) (@0718lol)
* fix(hooks): enforce excluded projects and client scope in missingProgramLine (#7045) (@0718lol)
* fix(hooks): enforce excluded projects and client scope in weekUsed (#7044) (@0718lol)
* fix(hooks): redact direct notes, honor tombstones, and enforce visibility policy (#6997) (@0718lol)
* fix(hooks): resolve workspace, structured tool failures, and quoted commands in Antigravity hook (#7025) (@0718lol)
* fix(hooks): suppress read-only and cross-project auto-inject noise and cache give-up scans (#6939)
* fix(hooks,digest): drop contrastive rule fragments, non-env walls, and scratch checkpoints (#6962)
* fix(hooks,tui): read git paths with -z for non-ASCII and spaced filenames (#6991) (@0718lol)
* fix(identity,cli): enforce policy, exclusions, and client scope in prefix ambiguity checks (#7036) (@0718lol)
* fix(index): cache cold directory mtimes and address stats span reads (#7052)
* fix(index): compact forgotten sessions from the existing index (#6970) (@trent130)
* fix(index): keep whole outputs that fit the budget (#7064) (#7070) (@SamuelZ12)
* fix(index): read only matched session records in forgetContentKeys (#6952) (@Kh05ifr4nD)
* fix(index): reject English pronouns and demonstratives as pivot candidates (#6935) (@perdakovich)
* fix(index): stop a rebuild that cannot read the sessions its stores dropped (#7040) (@qelr)
* fix(index): stream the experience sidecar so scoped hooks retain only queried projects (#6933) (@trent130)
* fix(index): take back a killed append instead of rebuilding (#6932) (@quatrecentdouze)
* fix(jetbrains): preserve session harness on fallback and normalize blame paths (#6919) (@AtharvVhanalkar)
* fix(log): withhold excluded project snapshots in deja log --last (#7038) (@0718lol)
* fix(mcp): enforce excluded projects across direct MCP context, resources, and show reads (#7021) (@0718lol)
* fix(mcp): enforce project/exclude scope, scrub orders, and warn on withdrawn lifecycles in MCP handoff (#6999) (@0718lol)
* fix(mcp): exclude DEJA_EXCLUDE_PROJECTS from active project instruction trailer (#7037) (@0718lol)
* fix(mcp): scrub orders, mark lifecycles, and scan full recent set in MCP resources (#6989) (@0718lol)
* fix(mcpserver): validate complete request IDs before batch replies (#6912) (@AtharvVhanalkar)
* fix(moved): read git log --name-only paths with -z (#7002) (#7013) (@ds0008)
* fix(nvim): keep the selected harness and pass recall queries after -- (#6921) (@M-Nabeegh)
* fix(peers): check hosts on load, read files with a BOM and clean learned machine names (#6959) (@MokiMeow)
* fix(pi): expand ~ and quotes in DEJA_BIN, add Cargo and Linuxbrew paths, strip BOM in prompt cache (#6948) (@JayChauhan2)
* fix(policy): enforce DEJA_EXCLUDE_PROJECTS in metaVisible and metaVisibleAllow (#7057) (@0718lol)
* fix(policy): strip leading UTF-8 BOM when loading and diagnosing policy.json (#6978) (@0718lol)
* fix(privacy): align unforget tombstone selectors with forget selectors (#6992) (@0718lol)
* fix(privacy): withhold every store on all read paths when the exclude file is unreadable (#6926) (@DevdattaRane)
* fix(project): match --project on segment boundaries and align handoff selection (#6995) (#7001)
* fix(prompt): share Russian stop words between recall and search (#7055) (@JuanMCanchala)
* fix(prompt): trim Cyrillic sentence dots and scope discourse stems (#7067)
* fix(raycast): require the execute bit, honor DEJA_BIN, and widen deja discovery in locateDeja (#6949) (@JayChauhan2)
* fix(redact): mask passphrases and secret, encryption and signing keys (#6927) (@paulosouza9)
* fix(redact): mask passwords given as user and password pairs (#7020) (@paulosouza9)
* fix(redact): mask passwords given to database, LDAP and archive commands (#6987) (@paulosouza9)
* fix(redact): mask passwords given to openssl, ssh-keygen, zip and keytool (#6934) (@paulosouza9)
* fix(redact): mask secrets given to config and login commands (#6986) (@paulosouza9)
* fix(redact): mask secrets in name/value pairs and XML elements (#6963) (@paulosouza9)
* fix(redact): mask tokens of Slack apps, GitLab, Shopify and other services (#6900) (@paulosouza9)
* fix(redact): mask values handed to a secret store (#6977) (@paulosouza9)
* fix(restore): find a path typed with ./ or ../ (#7063) (@Denzil10)
* fix(resume): refuse QoderWork desktop transcripts with deja show hint (#7058) (@0718lol)
* fix(review): read git paths with -z so non-ASCII file names match their sessions (#6965) (@Aeriss99)
* fix(review): redact secrets, honor tombstones, and enforce harness exclusion in review notes (#6996) (@0718lol)
* fix(rules): enforce CLI access policy and redact secrets in rules promote (#7022) (@0718lol)
* fix(rules): enforce trust policy, harness exclusion, and project exclusion in rules candidates (#7016) (@0718lol)
* fix(search): count calendar days across daylight saving changes (#6994) (@mmy-001)
* fix(search): enforce excluded projects and client scope in search-miss hints (#7042) (@0718lol)
* fix(secrets): scrub key-paired JSON secrets in deja secrets --scrub (#6988) (@0718lol)
* fix(sources): accept uppercase extensions and UTF-8 BOM headers in Kiro reader (#6983) (@0718lol)
* fix(sources): clear remaining sibling-prefix and case-ext gaps (#6903) (#6920) (@fgyeu)
* fix(sources): extract token usage and model from CodeBuddy and WorkBuddy transcripts (#7048) (@0718lol)
* fix(sources): guard piRoamSaid against negative mention counts and null chat (#7035) (@0718lol)
* fix(sources): handle uppercase extensions and UTF-8 BOM in CodeBuddy reader (#6984) (@0718lol)
* fix(sources): match compaction transcript and DB extensions case-insensitively (#6979) (@0718lol)
* fix(sources): read Orca agent-session-domain.db stores (#6924)
* fix(sources): read QoderWork desktop transcripts and state sidecars (#7046) (@0718lol)
* fix(sources): read model_ref and current_model in CodeArts Desktop transcripts (#7050) (@0718lol)
* fix(sources): recognize WorkBuddy file-rollback and acp-session sidecars (#7047) (@0718lol)
* fix(sources): scan QoderProjectRoots in compactionPlanQoder (#7056) (@0718lol)
* fix(sources): strip UTF-8 BOM and accept uppercase extensions in Gemini reader (#6980) (@0718lol)
* fix(sources): subtract cached_tokens from inclusive CodeArts prompt_tokens (#7051) (@0718lol)
* fix(sources): support current Antigravity token fields, multi-edit calls, exit_code, and sidecars (#7024) (@0718lol)
* fix(sources): track reverts and test outcomes from Claude's PowerShell tool (#7033) (@0718lol)
* fix(sources): track tool calls and errors in CodeBuddy and WorkBuddy transcripts (#7049) (@0718lol)
* fix(sources,index): strip Codex app context tags and skip encrypted send_message payloads (#6951) (@Kh05ifr4nD)
* fix(stats): exclude DEJA_EXCLUDE_PROJECTS in cached stats summaries and spans (#7039) (@0718lol)
* fix(team): preserve current topic when replaying superseded events (#6969) (@AtharvVhanalkar)
* fix(usage): agree the counters on future rows, strip the BOM, and clean the log path (#6964) (@tadatrolai)
* fix(vault): strip leading UTF-8 BOM in LoadConfig and existing file encryption (#6982) (@0718lol)
* fix(vscode): stage installation and discover Cargo and Linuxbrew binaries (#6913) (@AtharvVhanalkar)
* fix(writeback): accept uppercase .JSONL, .JSON and .zst extensions in write-back targets (#6966) (@tadatrolai)
* fix(zed): ignore blank binary setting and add more binary paths (#6956) (@beiryu)
### Performance
* perf(embed): rank compact semantic candidates once per query (#7066) (@Kh05ifr4nD)
* perf(hook): reduce repository body-token allocations (#7062) (@hawchou1995)
### Documentation
* docs(guide): update claude project purge to claude purge (#7012)
* docs(show): explain how to read and page through a conversation (#6976) (@Kh05ifr4nD)
* docs: fix deletion safety, harness counts, anchors, and SEO metadata (#7015)
### Other
* Preserve trailing comments when expanding inline JSONC blocks (#6918) (@AtharvVhanalkar)
* chore(release): prepare 0.27.0 (#7073)
* chore: pin the manifests to 0.26.3 (#6917)
* doctor: use linear UTF-8 matching in ServerPatternMatch and move off-switch matchers to internal/doctor (#6958) (@yuga-hashimoto)
* refactor(doctor): move the check runner into internal/doctor (#6957) (@tadatrolai)
* team: handle bracketed IPv6 SCP remotes and inline SSH comments (#6914) (@AtharvVhanalkar)
* test(proc): retry Windows sharing refusals in marker helper (#6993)

## Install

```sh
curl -fsSL https://raw.githubusercontent.com/vshulcz/deja-vu/main/install.sh | sh
go install github.com/vshulcz/deja-vu/cmd/deja@v0.27.0
brew install deja-vu
```


