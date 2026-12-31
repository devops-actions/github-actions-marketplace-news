---
title: wirepulse — Animated README SVGs
date: 2026-12-31 02:52:04 +00:00
tags:
  - Rynia
  - GitHub Actions
draft: false
repo: https://github.com/Rynia/wirepulse
marketplace: https://github.com/marketplace/actions/wirepulse-animated-readme-svgs
version: v0.8.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action compiles architecture diagrams into animated SVGs that can be directly embedded in GitHub READMEs. It supports various input formats including the Wirepulse DSL, Mermaid flowcharts, Docker Compose, and repository workspaces to automatically generate diagrams representing event-driven architectures or software stacks. The action is built with pure TypeScript and zero runtime dependencies, ensuring fast and secure diagram generation for project documentation purposes.
---


Version updated for **https://github.com/Rynia/wirepulse** to version **v0.8.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/wirepulse-animated-readme-svgs) to find the latest changes.

## Action Summary

This GitHub Action compiles architecture diagrams into animated SVGs that can be directly embedded in GitHub READMEs. It supports various input formats including the Wirepulse DSL, Mermaid flowcharts, Docker Compose, and repository workspaces to automatically generate diagrams representing event-driven architectures or software stacks. The action is built with pure TypeScript and zero runtime dependencies, ensuring fast and secure diagram generation for project documentation purposes.

## What's Changed

`wirepulse v0.8.0` introduces the **Zero-JS Motion Engine** — CSS-only staged cascades (`motion: cascade`) and comet flow (`flow: comet`) that play directly inside GitHub READMEs with **0 runtime dependencies**, Safari/Camo-safe timing, and a **0-byte diff** on existing diagrams that don't opt in.

This release also marks **20 unique external contributors (37 merged PRs)** on `wirepulse`. Thank you to everyone who shipped code, tests, layouts, importers, templates, and bug fixes!

## Quick Links
- **Live Studio:** https://rynia.github.io/wirepulse/
- **Try the new showcase:** `npx wirepulse init --template ai-agent-cascade`
- **Share diagrams & feedback:** https://ryniastudios.com.tr/discord/github

## Motion Engine Benchmarks
Measured median render time and SVG size (with automatic graceful degradation at 64 comet edges, 128 animated edges, 32 stages, and 32 KiB motion CSS):

| Edges | Classic | Comet + Cascade | Result |
|---:|---:|---:|---|
| 20 | 0.80 ms / 35.1 KB | 0.93 ms / 34.6 KB | 3 stages |
| 50 | 1.35 ms / 66.8 KB | 2.34 ms / 66.7 KB | 3 stages |
| 100 | 2.87 ms / 121.5 KB | 3.17 ms / 93.7 KB | 1-layer fallback |
| 200 | 6.45 ms / 228.4 KB | 6.28 ms / 144.7 KB | static SVG |

## What's Changed in [0.8.0] - 2026-12-30

### Added
- **Motion Engine (`src/motion/`):** `motion: parallel|cascade` and a global `flow: packet|pulse|comet|dash|solid` animate edges with CSS only, on one shared loop. Cascades follow data-flow order through fan-outs, joins, cycles and `<->` edges, at a pace the eye can follow (1.2 s per stage at normal speed). A single `flow=comet` edge also turns the engine on. Diagrams that use none of these compile to the same bytes as before.
- **Motion Limits:** Large diagrams use simpler comets (over 64 comet edges), merged stages (over 32) or a static SVG (over 128 animated edges or 32 KiB of motion CSS). The CLI, `compileDiagram().warnings` and Studio report it.
- **Studio MOTION Panel (`src/studio-html.ts`):** Flow, sequence and speed controls that stay in sync with the source, a reduced-motion preview and live stage and loop figures. Studio opens with the new `ai-agent-cascade` template, a 9-node, 5-stage AI agent architecture.
- **Studio Share Link (`src/studio-html.ts`):** Downloading the SVG or copying a README snippet shows a one-line link to the `#wirepulse` Discord channel in the existing notification. No popup, and nothing is sent.
- **Sequence Diagrams (`src/sequence-layout.ts`, #61 by `@StillnWater`):** Opt-in `mode: sequence` draws animated lifelines and message rows in declaration order, including return, self and bidirectional messages.
- **Profile Cards (`src/profile.ts`, #60 by `@StillnWater`):** `wirepulse profile <profile.json>` generates light and dark Bento SVG cards and a ready-to-paste README snippet from local JSON.
- **Mermaid Chained Edges (`src/mermaid.ts`, #73 by `@blazze-dev`):** `A --> B --> C` and `A & B --> C --> D & E` import every edge with its own label, style and direction instead of being skipped.
- **Nested Compose `depends_on` (`src/compose.ts`, #85 by `@elmehdibajji45-lang`):** Reads single-line nested mappings such as `depends_on: {db: {condition: service_healthy}}`.
- **Optional Compose Dependencies (`src/compose.ts`, #64 by `@Amaann190`):** `required: false` entries become dashed edges labeled `optional` instead of causing a warning.
- **Streaming RAG Template (`src/templates.ts`, #46 by `@jeremyjpj0916`):** `wirepulse init --template rag` follows a query through vector search and streams tokens back to the client.

### Changed
- **Studio Redesign (`src/studio-html.ts`, #78):** Refreshed visual identity, a toolbar that wraps into input, appearance and export groups, and a compact mobile layout.

### Fixed
- **Layout (`src/layout.ts`):**
  - Self-loops and separate reciprocal edges get their own lanes and readable labels (#45 by `@StillnWater`).
  - Labels on parallel reciprocal edges no longer overlap cards or each other (#58 by `@elmehdibajji45-lang`).
  - Layer-skipping edges and their labels go around intermediate cards (#59 by `@elmehdibajji45-lang`).
  - Detours are re-checked against every card, and their labels no longer overlap (#72 by `@jay23606`).
  - Blocked fan-outs to an adjacent layer no longer run through sibling cards (#87 by `@StillnWater`).
- **Parser & Dragging (`src/parser.ts`):**
  - JSON diagrams merge duplicate nodes, create undeclared edge endpoints and report malformed entries by index (#41 by `@Lazorisnotgood`).
  - Dragging a node in Studio finds the exact node ID and keeps labels, comments and line endings intact (#42 by `@sw1tch3roo`).
  - Quoted labels that look like `key=value` survive parsing and dragging (#77 by `@renbudeOVO`).
- **Mermaid Import (`src/mermaid.ts`):**
  - Subroutine `[[ ]]` and double-circle `((( )))` shapes no longer leak delimiters into labels (#55 by `@elmehdibajji45-lang`).
  - Arrows without surrounding spaces and lines with trailing semicolons are parsed (#57 by `@elmehdibajji45-lang`).
- **Compose Ports (`src/compose.ts`, #56 by `@zawarudo-coder`):** Host ports are read correctly from `${VAR:-default}` interpolation.
- **Repo Analysis (`src/repo-analyzer.ts`, `src/repo-local.ts`):**
  - Filenames that merely contain `ast`, such as `Toast`, are no longer detected as a parser (#52 by `@elmehdibajji45-lang`).
  - `Cargo.toml` and all four standard Compose filenames are read (#84 by `@jay23606`).
- **Text Metrics (`src/text-metrics.ts`, #69 by `@CyberKun`):** Labels are measured, wrapped and truncated without splitting emoji or combining marks.
- **Validator False Positives (`src/validator.ts`):**
  - Plain text inside SVG text nodes no longer fails the CSP check; nested `<style>` is still checked (#65 by `@jay23606`).
  - Attribute text, such as a title containing `once = true`, is no longer reported as an event handler or `javascript:` URI (#86 by `@jay23606`).
- **MCP Server (`src/mcp.ts`):**
  - Tool failures return `isError` with the request `id` instead of a `-32700` parse error (#44 by `@MikeiasYuri`).
  - `compile_diagram` matches theme names case-insensitively and returns an error that lists the valid themes when `theme` is unknown or not a string (#82 by `@Siddardha-CH`, closes #81).
- **Studio Interactions (`src/studio-html.ts`, #78):** The Copy README menu is no longer clipped, zoomed diagrams stay fully scrollable, node dragging is accurate at any zoom and works on touch screens, clipboard failures are reported, paused SVG downloads warn, and the WebM export releases its object URL.

### Security
- **Linear-Time Workspace Globs (`src/workspaces.ts`, #70 by `@elmehdibajji45-lang`, closes #68):** Replaces the backtracking matcher, which could take exponential time on crafted patterns in an analyzed repository, and adds nested braces, `?` and `[]` classes.

### Accessibility
- **Studio (`src/studio-html.ts`, #78):** Native modal dialogs, labelled fields, `aria-pressed` / `aria-expanded` state, Escape for the icon panel, visible focus, and reduced-motion support. Exported SVGs are unchanged.

**Full Changelog**: https://github.com/Rynia/wirepulse/compare/v0.7.0...v0.8.0

