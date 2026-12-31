---
title: GDA — 2D GameDev Architect Check
date: 2026-12-31 10:06:17 +00:00
tags:
  - sebakine
  - GitHub Actions
draft: false
repo: https://github.com/sebakine/2d-gamedev-architect-skill
marketplace: https://github.com/marketplace/actions/gda-2d-gamedev-architect-check
version: v1.5.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  2D GameDev Architect (GDA) is an open-source AI skill designed for building 2D and 2.5D games in Godot, Unity, Phaser, KAPLAY, and Bevy engines. It provides clear guidance and visual discipline by enforcing clean sprite cutouts, lighting/shader hierarchy, and audio hygiene. Additionally, it offers an offline Rust CLI for diagnosing code dependencies, sprite transparency issues, and clipped audio, helping developers create high-quality games efficiently and with fewer bugs.
---


Version updated for **https://github.com/sebakine/2d-gamedev-architect-skill** to version **v1.5.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/gda-2d-gamedev-architect-check) to find the latest changes.

## Action Summary

2D GameDev Architect (GDA) is an open-source AI skill designed for building 2D and 2.5D games in Godot, Unity, Phaser, KAPLAY, and Bevy engines. It provides clear guidance and visual discipline by enforcing clean sprite cutouts, lighting/shader hierarchy, and audio hygiene. Additionally, it offers an offline Rust CLI for diagnosing code dependencies, sprite transparency issues, and clipped audio, helping developers create high-quality games efficiently and with fewer bugs.

## What's Changed

﻿## GDA v1.5.0 — Audit Hardening, Unified Triage (`doctor --full/--rescue`), `gda_audio` MCP, 2.5D Showcase & Apache-2.0 Core

### Highlights
- **Security Hardening & Supply-Chain Integrity:** `#![forbid(unsafe_code)]` enforced across the Rust CLI core (`0` unsafe blocks, `0` shell spawns verified by Security Audit CI), workspace-confined `gda mcp` by default (`--workspace DIR` / `--allow-any-root`), shared `src/walk.rs` symlink/NTFS junction rejection & bounded file reads, SHA-256 hash-pinned CI Python deps (`requirements-ci.txt --require-hashes`), Dependabot for `cargo` + `pip`, and SLSA build-provenance attestations covering all 9 release archives **and** `SHA256SUMS.txt`.
- **Unified Triage & 9th MCP Tool:** Added `gda doctor [ROOT] [--full | --rescue] [--strict] [--json]` (and MCP `gda_doctor` `full`/`rescue` modes) composing `doctor + analyze + slop + assets --heuristics + audio` in one offline pass with blast-radius strangler extraction ordering, plus **`gda_audio`** as the **9th local MCP tool** (`9` tools, `70` resources, `29` prompts), `audio`/`audio-strict` inputs in `action.yml`, `gda mcp config --host windsurf`, and Vanilla HTML5 Canvas engine detection.
- **Native Rust CLI Expansions & Precision Fixes:** Added zero-Python `gda init --engine <godot|unity|web|bevy> [--layered]`, zero-dependency WAV audio auditor `gda audio`, PNG quality heuristics (`GDA-ASSET-005/006/008`) with `--heuristics`, 12 deterministic `gda slop` rules, and cross-OS LF-deterministic packaging across **4 CLI platforms** (Windows x64, Linux x64, macOS Intel x64, and native Apple Silicon **`aarch64-apple-darwin`**).
- **2.5D Boomer Shooter Showcase & Context Optimization:** Added playable **SOLARIS BREACH** (`showcase/bevy-solaris-breach`, Bevy `0.17.3` Rust Vulkan verified, `5/5` headless tests, `0` strict CLI findings), 13th genre (`boomer-shooter-25d`), reduced `SKILL.md` to `722` tokens (`common = 1,189`, `-37.3%` context & `-26.1%` turns in 3-way A/B evaluation), and upgraded the bilingual landing page with local SVG brand marks and `GoogleChrome/modern-web-guidance` platform patterns.
- **Hybrid Licensing:** Core migrated to **Apache-2.0** + `NOTICE`; showcases and showcase media governed under `showcase/LICENSE-SHOWCASE.md` (prior releases `<= v1.3.0` and the frozen Claude Directory snapshot remain unchanged).

### Verify Downloads
```sh
# macOS / Linux
shasum -a 256 -c SHA256SUMS.txt

# GitHub CLI provenance attestation
gh attestation verify SHA256SUMS.txt --repo sebakine/2d-gamedev-architect-skill
gh attestation verify gda-skills-standalone.zip --repo sebakine/2d-gamedev-architect-skill
```

*Note: The Anthropic Claude Official Directory plugin (`plugins/gda/`, `.claude-plugin/`) remains frozen independently of this GitHub release.*

