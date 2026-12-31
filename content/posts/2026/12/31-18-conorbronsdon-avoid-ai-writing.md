---
title: Avoid AI Writing Gate
date: 2026-12-31 18:24:26 +00:00
tags:
  - conorbronsdon
  - GitHub Actions
draft: false
repo: https://github.com/conorbronsdon/avoid-ai-writing
marketplace: https://github.com/marketplace/actions/avoid-ai-writing-gate
version: v3.44.3
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  The `avoid-ai-writing` GitHub Action is designed to audit and rewrite text to remove AI writing patterns. It supports both detect-only and edit-in-place modes, along with voice profiles. The action detects common AI-generated patterns by severity (P0, P1, P2) and rewrites passages using only the facts provided in the draft. It also reviews its own rewrite and makes additional editing passes if necessary, reporting changes made to the text.
  
  ## Key Capabilities
  - **Detects AI writing patterns:** Flags common AI-generated patterns along with severity scores.
  - **Rewrites content:** Automatically edits the text to remove AI-generated patterns using only the provided facts.
  - **Reviews and edits:** Makes one more editing pass if necessary to improve the quality of the rewritten content.
  - **Reports changes:** Provides a summary of what was changed and what remains for review.
---


Version updated for **https://github.com/conorbronsdon/avoid-ai-writing** to version **v3.44.3**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/avoid-ai-writing-gate) to find the latest changes.

## Action Summary

The `avoid-ai-writing` GitHub Action is designed to audit and rewrite text to remove AI writing patterns. It supports both detect-only and edit-in-place modes, along with voice profiles. The action detects common AI-generated patterns by severity (P0, P1, P2) and rewrites passages using only the facts provided in the draft. It also reviews its own rewrite and makes additional editing passes if necessary, reporting changes made to the text.

## Key Capabilities
- **Detects AI writing patterns:** Flags common AI-generated patterns along with severity scores.
- **Rewrites content:** Automatically edits the text to remove AI-generated patterns using only the provided facts.
- **Reviews and edits:** Makes one more editing pass if necessary to improve the quality of the rewritten content.
- **Reports changes:** Provides a summary of what was changed and what remains for review.

## What's Changed

### Fixed

- The detector no longer slows down on text with a run of abbreviation dots after "not simply", such as "v.v.v.". Scan time doubled with each one. What it flags is unchanged. If you run the detector on text from other people, upgrade from 3.41.0 or later.


