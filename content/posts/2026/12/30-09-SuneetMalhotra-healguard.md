---
title: healguard check AI test fixes and self-heals
date: 2026-12-30 09:41:46 +00:00
tags:
  - SuneetMalhotra
  - GitHub Actions
draft: false
repo: https://github.com/SuneetMalhotra/healguard
marketplace: https://github.com/marketplace/actions/healguard-check-ai-test-fixes-and-self-heals
version: v1.1.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  healguard is an independent verifier that helps fix and verify self-healing and AI-repaired UI tests by checking the element against recorded evidence and comparing the actions' effects. It ensures that every healed locator matches the original record, preventing false positives or wrong fixes. The action provides a comprehensive audit trail of heal decisions and can detect code changes made by AI healers to ensure accuracy.
---


Version updated for **https://github.com/SuneetMalhotra/healguard** to version **v1.1.0**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/healguard-check-ai-test-fixes-and-self-heals) to find the latest changes.

## Action Summary

healguard is an independent verifier that helps fix and verify self-healing and AI-repaired UI tests by checking the element against recorded evidence and comparing the actions' effects. It ensures that every healed locator matches the original record, preventing false positives or wrong fixes. The action provides a comprehensive audit trail of heal decisions and can detect code changes made by AI healers to ensure accuracy.

## What's Changed

Fingerprints and the baseline file are unchanged, so baselines recorded with 1.0.0 work as they are. Verdicts change in two situations (the first two items below). The first can turn an `uncertain` heal into a failed check.

### Fixed

- Names made only of symbols, such as "+" and "-", counted as overlapping, so a plus button healed to a minus button was `uncertain`. It is now `different`. The cost: a symbol swapped for a similar one, such as "×" for "✕", is now `different` too. Found by the independent [self-healing locator benchmark](https://github.com/niranjankagri/self-healing-locator-benchmark) (case EXT-076).
- A message that gained `role="alert"`, `"status"` or `"log"` and kept its text and tag was `different`, so the right message was rejected. The role no longer decides there: the verdict is `same`, or `uncertain` if the heading or container changed too. Raised by Niranjan Kumar Agri, whose [self-healing locator benchmark](https://github.com/niranjankagri/self-healing-locator-benchmark) covers it (case EXT-129).
- When the healed element holds the old text plus more and has lost its heading or container, the reason now says it may be a container around the element, not a "possible copy edit". The verdict is still `uncertain`. Same source (case HLM-06).

### Changed

- Healing is faster on pages with many elements: listing the candidates of a 100-row table took 210 ms instead of 552 ms, and of a 500-row table 428 ms instead of 1583 ms (medians of 3 on one machine). Each candidate used to work out the name of every element with its role again.
