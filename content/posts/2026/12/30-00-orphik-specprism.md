---
title: SpecPrism Gate (v3)
date: 2026-12-30 00:47:12 +00:00
tags:
  - orphik
  - GitHub Actions
draft: false
repo: https://github.com/orphik/specprism
marketplace: https://github.com/marketplace/actions/specprism-gate-v3
version: v3.2.7
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  SpecPrism is a tool that helps AI coding agents write rules before code is written and checks diffs before PRs merge. It uses deterministic diff forensics to detect potential issues and provides an optional LLM peer review with your own key. The action automates the process of refracting ideas, enforcing peer posture, and gating PRs with up to 3 findings by default.
---


Version updated for **https://github.com/orphik/specprism** to version **v3.2.7**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/specprism-gate-v3) to find the latest changes.

## Action Summary

SpecPrism is a tool that helps AI coding agents write rules before code is written and checks diffs before PRs merge. It uses deterministic diff forensics to detect potential issues and provides an optional LLM peer review with your own key. The action automates the process of refracting ideas, enforcing peer posture, and gating PRs with up to 3 findings by default.

## What's Changed

**This release can turn a green check red**

Earlier versions could say PASS for a change that they hadn't read, or had read under the wrong file name. 3.2.7 reads those changes, or stops with an error that says why.

| Case | 3.2.6 | 3.2.7 |
|---|---|---|
| A rule has a field that isn't known, such as `forbid_pattern` or `path` | The field was ignored, so the rule checked nothing or the wrong files | **An error** that names the field and lists the known ones |
| One line breaks a `warn` rule and then a `block` rule | WARN | **BLOCK** |
| A patch with several files and no `diff --git` lines, for example from `diff -u` or `svn diff` | One file, under the last name | Every file |
| Your own Git settings change what `git diff` prints: colors, an outside diff tool, prefixes, copies, submodules or `textconv` | Files or lines were missing, or a rule for `src/**` didn't match | The same result as without those settings |
| `gate --base` in a subfolder | New files elsewhere were missing, and paths could be shortened | The same files as in the top folder |
| `git diff > change.diff` in Windows PowerShell 5.1, which saves UTF-16 | PASS with 0 files | Checked |
| Text in which no changed file can be found | PASS with 0 files | **An error** |

**If you see a new error**

- **"unknown field"**: fix the spelling in `.specprism/invariants.yaml`. For your own notes, use a `#` comment.
- **"could be changed code or the start of another file"**: a removed line `-- x` looks the same as the start of a file, and the line counts in this patch don't settle it. Use the unedited output of `git diff`.
- **"starts an email from git format-patch"**: the gate refuses these, because the commit message above the change could pass for code. Use `git diff`, or the `.diff` link on GitHub instead of `.patch`.

An ordinary `gate --base main` and the GitHub Action give the same report as before, unless one of the cases above applies.

**Also changed**

- An install of `specprism` takes about a fifth of the space, because it no longer brings in two packages that it didn't use.
- MCP: `specprism_gate` returns an error for a `gitDiff` that it can't read.

**For code that imports `@specprism/core`**

- `parseUnifiedDiffWithLineNumbers` now throws for a patch that it can't read, and so does every function that reads a `gitDiff` with it. `trimDiffForLlm` only shortens the text, so it doesn't check. `getPatchError` returns the reason, or `null`.
- `parseInvariantsYaml` throws for a field that isn't known.
- `@specprism/core/patch` is a new entry point with only the patch reader. It runs in a browser.

**Known limits**

- In a subfolder, the gate looks for `.specprism/invariants.yaml` there and not in the repo's top folder. Run it in the top folder.
- A file type that your Git settings mark as binary still has no lines for the gate to check.
- `audit-diff` has its own older parser and doesn't have these fixes.

---

100% free MIT open-core release synced from spec-prism@d987819. Includes @specprism/core, @specprism/mcp-server (3-tool stateless MCP), specprism CLI (refract + 3-layer gate + --mutate), Agent Skill (npx skills add orphik/specprism), always-on colleague.md peer rule, and GitHub Action (uses: orphik/specprism/gate@main). Live workbench: https://spec-prism.app

