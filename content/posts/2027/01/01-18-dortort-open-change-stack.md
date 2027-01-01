---
title: Open Change Stack
date: 2027-01-01 18:57:42 +00:00
tags:
  - dortort
  - GitHub Actions
draft: false
repo: https://github.com/dortort/open-change-stack
marketplace: https://github.com/marketplace/actions/open-change-stack
version: v1.1.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The GitHub Action analyzes each pull request and automates code review tasks by leveraging a language model, providing detailed insights into changed lines and files. It generates sticky comments if they fit within a comment limit or stores large payloads in Git refs. The extension displays these findings as a review workspace directly on the pull request page, facilitating easy navigation and submission of native reviews.
---


Version updated for **https://github.com/dortort/open-change-stack** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/open-change-stack) to find the latest changes.

## Action Summary

The GitHub Action analyzes each pull request and automates code review tasks by leveraging a language model, providing detailed insights into changed lines and files. It generates sticky comments if they fit within a comment limit or stores large payloads in Git refs. The extension displays these findings as a review workspace directly on the pull request page, facilitating easy navigation and submission of native reviews.

## What's Changed


v1.1.0 is a review-quality release. The walkthrough is shorter and easier to read, findings are better calibrated, and the extension now shows each diff as whole files. Payloads stay at `schema_version` "1.0", so you can upgrade the Action and the extension in either order.

### Overview and comment
- The overview is now a summary of two or three sentences plus up to five key points. It replaces the 2000-character narrative. The sticky comment shows the key points as a real list.
- Markdown emphasis no longer appears as literal asterisks, and the text no longer shows internal ids:
  - Hunk ids become a file and line range, for example "src/limiter/store.ts lines 7-20".
  - Layer ids become "layer 2".
  - Finding and change-group ids become their quoted titles.
- In the extension, these labels are links that open the matching layer and hunk. Ids inside paths are left alone.
- On the overview, the right panel lists every finding in the pull request.
- Long text expands with "Show more" instead of being cut off.

### Layers
- Layer titles say what the layer changes, in about 60 characters, instead of listing symbols.
- Layers record which earlier layers they build on. The rail and the layer header show these as "Layer N" chips.
- The rail shows stats for each layer: files touched, lines added and lines removed.

### Hunks
- Every analysed hunk gets a one-sentence summary and a High, Medium or Low complexity rating. This works in single-pass analysis and in map-reduce runs.
- The right panel has a new Hunks tab. It lists the layer's hunks with their line ranges, and you can filter by complexity, jump to a hunk, and comment on it. Findings keep their own tab.

### Findings
- The prompt now sets an evidence bar and a severity rubric, and asks for explanations of 600 characters or fewer.
- A deterministic Stage D filter drops two kinds of finding:
  - findings whose own explanation concludes that the code is correct
  - on workflow, action and dependency files, claims that a version, tag, action or package does not exist
- Ordinary defects about version strings, ignored errors or missing tests are kept. The job summary reports both counts.
- The existing verifier guarantees are unchanged: coverage, quoted-code removal (now counted across the summary and key points together), anchoring, the Mermaid fail-closed checks and the strict final parse.

### Diffs
- Diffs read as whole files. Each hunk shows in full on the page, not in a small scroll box. Old and new line numbers have separate gutters, and long lines wrap.
- Large layers render 30 files at a time, with a "Show more files" button.
- You can expand the unchanged lines between and around hunks. They are fetched on demand from api.github.com, so the extension needs no new permissions.
- Hunks that belong to other layers show as "Changed in layer N" links.
- Each file has a Viewed checkbox. Viewed state uses the same storage as before, so your earlier progress carries over.
- An optional Split (side-by-side) view is available in windows at least 900 px wide.

### Diagrams
- Diagrams now favour runtime sequence diagrams, with participants, messages and alt branches. Each diagram has a short title.
- New controls: zoom in, zoom out, fit to width, full screen (Esc closes it) and collapse.
- Clicking a participant in a sequence diagram, including an aliased one, jumps to its hunk. Sequence diagrams are themed for light and dark mode.

### Analysis modes
- A single pass now handles pull requests of up to 100 hunks. Larger ones use map-reduce, so the per-hunk summaries fit the model's output limit.
- Map batches hold at most 120 hunks. Very large pull requests therefore make more model calls than before: an 8,000-hunk diff now needs about 68 calls instead of about 12, with matching cost and run time.

### Prose fit
- Over-limit text is cut at a word boundary, not mid-word. Stage D prefers a sentence end that keeps at least 60% of the limit, then a whitespace boundary, then a hard cut. It never splits a code span or a humanized label, and it never goes over the limit.
- The prompt asks for at most seven layers for pull requests of up to 300 hunks, grouped by concern rather than by file.
- When more than ten layers survive, Stage D merges adjacent layers in the same cohort, lowest risk first, down to seven.

### Compatibility
- Extension 1.1.0 renders payloads from v1.0.x Actions:
  - A missing summary falls back to the narrative.
  - A missing rating shows as "Unrated".
  - Raw ids in old text show as links.
- Extension 1.0.1, the current Chrome Web Store version, reads payloads from Action 1.1.0. It ignores the new fields but still shows the summary and key points as text, and it shows the per-hunk notes. The store listing updates after the owner uploads the 1.1.0 package and Google's review completes.
- The published `changestack-artifact-v1.schema.json` gains four optional properties: `overview.summary`, `overview.key_points`, `layers[].depends_on` and `layers[].hunks[].complexity`. Its objects keep `additionalProperties: false`, so external validators pinned to the 1.0.x schema file will reject 1.1.0 payloads. Update them to the 1.1.0 schema asset.
- Per-hunk notes make payloads larger. When notes push a payload over the inline limit, the Action embeds a copy without the notes and adds a warning:
  - in `comment-only` mode, instead of publishing a comment with no payload
  - in `auto` mode, when the payload ref cannot be written (HTTP 403 or 404), instead of failing the run
- `@v1` now points at 1.1.0.

**Full Changelog**: https://github.com/dortort/open-change-stack/compare/v1.0.1...v1.1.0

