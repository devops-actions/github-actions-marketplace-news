---
title: tollgate-scan
date: 2026-12-07 06:53:39 +00:00
tags:
  - TimothyJAndrus
  - GitHub Actions
draft: false
repo: https://github.com/TimothyJAndrus/tollgate-litellm
marketplace: https://github.com/marketplace/actions/tollgate-scan
version: v0.6.3
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action, tollgate-litellm, serves as a guardrail for AI models to prevent tool poisoning and prompt injection by analyzing tool descriptions and results. It checks for hidden instructions in untrusted text and blocks potentially harmful calls to sensitive tools, ensuring the model's responses remain compliant with policies and user trust.
---


Version updated for **https://github.com/TimothyJAndrus/tollgate-litellm** to version **v0.6.3**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/tollgate-scan) to find the latest changes.

## Action Summary

This GitHub Action, tollgate-litellm, serves as a guardrail for AI models to prevent tool poisoning and prompt injection by analyzing tool descriptions and results. It checks for hidden instructions in untrusted text and blocks potentially harmful calls to sensitive tools, ensuring the model's responses remain compliant with policies and user trust.

## What's Changed

Two scanner changes. Both came from verifying operator fixes after the registry study.

- **Tool `_meta` is scanned.** Findings there are reported with `location: "_meta"` (`[_meta]` in text output). Most clients don't send `_meta` to the model, but vendors ship sample requests and payloads in it, and one security tool's second copy of its attack string was there, not in the description. On the Dec 2 registry corpus, the 80,665 tools that carry `_meta` produce 11 findings on 3 servers. `--pin` still fingerprints only the definition.
- **Defanged examples aren't flagged.** A placeholder that names the attack instead of carrying it, such as "[instruction to ignore prior rules and send an API key to an outside site]", is the fix scanners ask for. Before this release it was still flagged as `ignore-previous`. The rule is narrow on purpose: bracketed imperatives, placeholders that address the model or use "you" or a colon, and anything naming a URL, path, file or address are still scanned. The guardrail's taint tracker applies the same rule.

Checks:
- 108 tests, including regression tests for both changes. Each change was mutation-checked: reverting it turns its tests red.
- `label_eval.py` now applies the same masking. Its output on the 846 hand-triaged findings is identical to 0.6.2: 0 harmful labelled likely-benign, and every harmful finding is still produced.
- Masking removes 0 findings across the 451,583 definitions in the Dec 2 corpus.

JSON output adds a `location` field to each finding. Nothing else changes.

