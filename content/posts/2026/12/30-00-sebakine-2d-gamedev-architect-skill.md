---
title: GDA — 2D GameDev Architect Check
date: 2026-12-30 00:48:16 +00:00
tags:
  - sebakine
  - GitHub Actions
draft: false
repo: https://github.com/sebakine/2d-gamedev-architect-skill
marketplace: https://github.com/marketplace/actions/gda-2d-gamedev-architect-check
version: v1.3.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **GameDev Architect** is an AI skill designed to help game developers plan, build, and review playable levels using their AI coding agents. It automates the process of designing a first playable level by suggesting an engine and visual track, while also offering tools like `gda analyze` for code review and `gda frames` for frame time measurement. The Rust CLI provides local diagnostics and includes an MCP server to enhance development efficiency.
---


Version updated for **https://github.com/sebakine/2d-gamedev-architect-skill** to version **v1.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/gda-2d-gamedev-architect-check) to find the latest changes.

## Action Summary

**GameDev Architect** is an AI skill designed to help game developers plan, build, and review playable levels using their AI coding agents. It automates the process of designing a first playable level by suggesting an engine and visual track, while also offering tools like `gda analyze` for code review and `gda frames` for frame time measurement. The Rust CLI provides local diagnostics and includes an MCP server to enhance development efficiency.

## What's Changed

## GDA 1.3.0 — Studio Co-Creation, Failure Memory, Rust/Bevy AST & Godot 4 Showcase

### Highlights
- **Studio Co-Creation Before Code (`/pitch`, `/plan`)**: New games start with plain-language discovery, 2–3 creative alternatives with concrete tradeoffs, an evidence-based engine recommendation (Godot 4, Unity, Phaser/KAPLAY, Bevy), and an explicit user approval gate before writing gameplay code.
- **Anti-Coder-Art Pipeline (`/art`) & Cross-Discipline Studio Gate (`/qa`, `/review`, `/review-loop`)**: Explicitly separates `/prototype` grayboxes from presentable vertical slices with two visual tracks (Artisan Pixel-Art vs Lit Hand-Painted 2D/2.5D with normal maps, lighting, shaders and 48 kHz layered audio buses) and enforces `Tests ≠ Done` with live rendered screenshot inspection.
- **Persistent Failure Memory (`docs/LESSONS.md`) & 69 MCP Resources**: Added `templates/LESSONS_TEMPLATE.md` to `runtime-files.txt`, `scripts/init_project.py` and `gda mcp` (`7` tools, `69` resources including all `8` templates, `29` prompts) paired with `.gda-index.json` dependency graph lookup.
- **Unified CLI/MCP Routing & Atomic State Hardening**: `prompts/get` shares exact prerequisite and engine-conflict routing with `gda next`; removing any key from `Locked` requires per-key `--unlock`; atomic `.STATE.md.pending` staging handles concurrent writers and transient Windows file locks.
- **Rust/Bevy AST Analysis & Precision Upgrades**: `gda analyze` and `gda graph` now parse `.rs` `mod`/`use` edges via `syn` with explicit `coverage` reporting; eliminated false positives in `gda slop` (comment/string stripping, real Bevy `Query` AST checks, opt-in `pixel_art` and configurable `slop_rules`); nested Godot root resolution; RFC-4180 CSV support in `gda frames`; and SARIF export filtering out resolved `verified` findings.
- **Hardened GitHub Action & Packaging**: `action.yml` preserves `findings` and SARIF outputs on strict failure, supports optional `slop`/`index` inputs, and all workflows pin external actions by commit SHA. Added `gda-skills-standalone.zip` for direct extraction into `.claude/skills/`, `.agents/skills/`, `.cursor/skills/` or `.windsurf/skills/`.
- **Deepened Guides & Playable Godot 4.7 Showcase**: Upgraded all 12 genre guides, all 12 specialist roles, 6 core modules and 5 technical references; added [showcase/godot-aether-sanctum](https://github.com/sebakine/2d-gamedev-architect-skill/tree/v1.3.0/showcase/godot-aether-sanctum) (lit normal-mapped 4-chamber Metroidvania vertical slice, `5/5` headless tests, `0` strict `gda` findings) and [docs/evaluation.md](https://github.com/sebakine/2d-gamedev-architect-skill/blob/v1.3.0/docs/evaluation.md).

### Included Assets (Built & SLSA-Attested on GitHub Actions)
- **CLI Binaries:** `gda-x86_64-unknown-linux-gnu.zip` · `gda-x86_64-pc-windows-msvc.zip` · `gda-x86_64-apple-darwin.zip`
- **Host Plugins:** `gda-plugin-claude.zip` · `gda-plugin-codex.zip` · `gda-plugin-cursor.zip` · `gda-plugin-antigravity.zip`
- **Direct Skills Extraction (incl. Windsurf):** `gda-skills-standalone.zip`
- **Checksums:** `SHA256SUMS.txt`

> Note: The curated Claude Official Directory listing (`plugins/gda` v`1.2.3`) remains frozen independently pending separate directory-policy review.

