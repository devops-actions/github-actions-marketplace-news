---
title: Nomos Zero-Trust PR Proof
date: 2026-12-30 01:55:48 +00:00
tags:
  - mgantlett
  - GitHub Actions
draft: false
repo: https://github.com/mgantlett/nomos
marketplace: https://github.com/marketplace/actions/nomos-zero-trust-pr-proof
version: v4.50.6
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Nomos is a single 20 MB static Go binary that provides five composable building blocks between coding agents and Git to automate code review, branch management, and memory tracking. It helps teams manage their codebases more efficiently by reducing routine line-reading and enforcing best practices before committing changes.
---


Version updated for **https://github.com/mgantlett/nomos** to version **v4.50.6**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/nomos-zero-trust-pr-proof) to find the latest changes.

## Action Summary

Nomos is a single 20 MB static Go binary that provides five composable building blocks between coding agents and Git to automate code review, branch management, and memory tracking. It helps teams manage their codebases more efficiently by reducing routine line-reading and enforcing best practices before committing changes.

## What's Changed

> Backports pure-Go Blood and Rattle AI-native dialect X-Ray scanning, calibrates cold zero-config X-Ray sensors for near-zero false positives across wild repositories, and sharpens attested release-sink causality on the `v4.50.x` maintenance line.

### Verification & X-Ray
- **Pure-Go Blood (`.blood`) and Rattle (`.rt`) dialect scanning** - Adds zero-CGO structural X-Ray scanning with contract-block skipping, `.core.antt` exclusion, and `package.blood` unit-root resolution while keeping the 12 core production languages (`INT-2901`, `SUB-5042`).
- **High-confidence cold X-Ray CWE & token scanning** - Uses exact-line AST and call-site CWE checks (`?`, `$1`, `:name`, `@name` bind parameters) and counts verified credential tokens without workstation path false positives (`INT-2896`, `SUB-5036`, `INT-2898`, `SUB-5038`).
- **Advisory install docs & declarative `.envrc` handling** - Demotes visible Markdown install snippets and declarative `direnv` `.envrc` files to non-penalizing advisories and skips unlinked prose backtick path guesses (`INT-2896`, `SUB-5036`, `INT-2898`, `SUB-5038`).
- **Shared Markdown front-end & agent-surface role split** - Unifies Markdown parsing in `mddoc`, separates repository agent configs from `SKILL.md` and `PERSONA.md` catalogues, and tightens host-path, JS `exec`, and loop-header precision (`INT-2892`, `SUB-5030`).

### CLI, Governance & Packaging
- **Attested-HEAD release-sink causality** - Allows pure `git push` under post-verification external-read session taint when `HEAD` matches an unmodified `refs/notes/nomos/releases` Golden Commit (`INT-2892`, `SUB-5030`).
- **58-gate packaging & MCP icon alignment** - Synchronizes 58-gate counts, Mechanical Owl MCP registry branding, and launcher package metadata across distribution manifests (`INT-2843`, `SUB-4975`, `SUB-5046`, `SUB-5048`).

<details>
<summary><strong>Verified 2PC Commit Ledger</strong></summary>

## Changelog

### Intent & Specifications
* 1b7d4735f67a6a21b1fb2a70367d0ac3c9ac6e21 [INT-2843] docs(intent): backport 58-gate packaging parity, Owl MCP icon...
* 57ed20ad885aed97326e0ab5ad0ba5d454214905 [INT-2892] docs(specs): backport X-Ray precision specs (INT-2867, INT-2888)...
* bec11888c804ff3cf1e9052fcbe1253189fed5c3 [INT-2896] docs(specs): backport cold X-Ray high-confidence pull-back and...
* 67daa6e37b61c403f502f980306077058f28966a [INT-2898] docs(specs): backport declarative .envrc advisory disposition...
* 4f09baa6509523da69f26aad60527ed75694712c [INT-2901] docs(specs): backport Blood and Rattle AI-native dialect...

### Verification & Quality Gates
* 326db45ba9439a3b860cf87d246c406fc40588ce [SUB-5036] fix(capbac,verify,xray): backport cold X-Ray high-confidence...
* cc3a5e19f48bc63d3ed8dd099bd463dd32cd5158 [SUB-5042] feat(polyast,xray): backport pure-Go Blood (.blood) and Rattle...

### Configuration & Workspace
* a6ca6a4eeaf89d24a052fd27a3fe325acef43fad [SUB-5030] fix(workspace,capbac,verify,xray): backport mddoc and...

### Release & Packaging
* cd7938e4be70991bf60ce760ebb9e45f374b84a2 [SUB-4959] chore(release): sync PKGBUILD Linux SHA-256 digests for v4.50.5
* aeea167872303875535a405ee2517bc0aab98ea2 [SUB-4975] fix(brand): backport 58-gate packaging, Mechanical Owl MCP icon,...
* 07053fd5e697979a44bb0e0307839970bbfb34b4 [SUB-5038] fix(agentingress,xraycwe): backport declarative direnv .envrc...
* e5cefc07a15737a9aef998b000cacc9f9eabd795 [SUB-5046] chore(release): prepare v4.50.6 Open-Core milestone release and...
* f49ed2548ed2cf3c6cb14c131024d89ebaf72218 [SUB-5048] chore(release): trim v4.50.6 CHANGELOG bullets for Voice-Gold cap
* 7e4b4dfbae380948e6a1e55117349d5659cb2414 [SUB-5050] chore(release): prepare v4.50.6 milestone release changelog coverage

**Full Changelog**: https://github.com/mgantlett/nomos/compare/v4.50.5...v4.50.6

</details>

<details>
<summary><strong>Included <code>v4.50.0</code> Milestone Features</strong></summary>

> Ships 4-ring supply-chain defense across all 8 coding agents with Day-0 SHA-256 pinning, control-plane escalation locks, and post-merge quarantine.

### Security & Verification
- **Ring 1 agent-ingress gate & SHA-256 pinning** - Detects unpinned hooks across 8 coding agents, `folderOpen` tasks, devcontainer `initializeCommand`, OpenCode plugins, credential redirects, `autoApprove` bypasses, and hidden BiDi/GlassWorm Unicode (`INT-2726`, `SUB-4683`, `SUB-4687`).
- **Covert instruction loader scanner (`ASC-INS-01`)** - Flags hidden shell loaders in agent instruction files (visible text and HTML comments) and weights ingress risks into X-Ray scores (`INT-2731`, `SUB-4693`).
- **JSONC & symlink hardening** - Added pure-Go JSONC stripping, `.mcp.json` `headersHelper` checks, workspace-root symlink anchoring, and `GIT_DIR` scrubbing in Git ingress hooks (`SUB-4688`).
- **Auto-pin Day-0 agent configs on init** - Writes `nomos.baseline.json` automatically during `nomos init` when existing agent manifests require SHA-256 pinning (`SUB-4690`).

### Workspace & Agent Hooks
- **Ring 2 control-plane self-escalation lock** - Prompts (`ask`) in Branch Guard mode and hard-blocks (`deny`) in strict mode or `SUB-*` worktrees against edits to governance hooks and configs (`INT-2727`, `SUB-4684`).
- **Ring 3 `git-ingress` quarantine & Ring 4 taint** - Installs `.user`-preserving `post-merge` and `post-checkout` hooks for diff-scoped ingress checks with opt-in quarantine and `SessionStart` taint (`INT-2728`, `SUB-4685`).
- **Windows NTFS hook idempotency** - Skips POSIX exec-bit checks on Windows and downgrades mislabeled `feat(...)` commit prefixes on test-only diffs (`SUB-4702`).
- *Internal CI, red-team & packaging maintenance (`INT-2733`, `INT-2735`, `SUB-4695`, `SUB-4698`).*

</details>


