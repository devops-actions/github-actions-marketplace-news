---
title: pickle-sentry
date: 2026-12-05 06:44:20 +00:00
tags:
  - Sun-Wukhan
  - GitHub Actions
draft: false
repo: https://github.com/Sun-Wukhan/pickle-sentry
marketplace: https://github.com/marketplace/actions/pickle-sentry
version: v0.6.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  pickle-sentry is a tool that scans codebases and datasets for potential security vulnerabilities related to pickle deserialization, including the CVE-2026-57845 attack vector associated with Hugging Face's `datasets` pandas builder RCE. It inspects both code that loads pickles and package dependencies before installation, helping teams identify and mitigate risks in their model development and deployment processes. The action uses static analysis to detect unsafe loaders without executing the files, ensuring a comprehensive security assessment.
---


Version updated for **https://github.com/Sun-Wukhan/pickle-sentry** to version **v0.6.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pickle-sentry) to find the latest changes.

## Action Summary

pickle-sentry is a tool that scans codebases and datasets for potential security vulnerabilities related to pickle deserialization, including the CVE-2026-57845 attack vector associated with Hugging Face's `datasets` pandas builder RCE. It inspects both code that loads pickles and package dependencies before installation, helping teams identify and mitigate risks in their model development and deployment processes. The action uses static analysis to detect unsafe loaders without executing the files, ensuring a comprehensive security assessment.

## What's Changed

## pickle-sentry 0.6.0 — invoked ML globals, concatenated streams, module rebinds, tolerant zip reading

Benchmark on the published corpus (docs/BENCHMARK.md), same criteria as 0.5.0: malicious caught **76 → 95 / 96**, benign false flags unchanged (5 / 24), zero regressions. 167 tests, zero dependencies, Python 3.9+.

**Invoked ML globals** — new rule `PICKLE-INVOKED-ML-GLOBAL` (critical): a pickle that invokes a `torch.*` / `numpy.*` global via REDUCE / NEWOBJ / INST is flagged unless the global is a standard tensor/array reconstruction entry point (`torch._utils._rebuild_tensor_v2`, `torch.storage.TypedStorage`, `numpy.dtype`, and peers). The published GHSA bypass class reaches code execution through exactly the non-reconstruction entry points: profilers, config loaders, exec wrappers, string evaluators. A mere reference is not flagged.

**Concatenated streams** — a pickle stream ends at its STOP opcode; anything appended after it was previously invisible. Up to 8 concatenated streams are now analysed and judged together, so a benign first stream no longer hides a hostile second one.

**Module rebinding** — new rule `PICKLE-MODULE-REBIND` (high; critical when the bound names include eval / exec / builtins and peers): BUILD applied directly to a global value, classically a module object, rewrites that module's attributes during unpickling (the sys-module-override shape). Legitimate pickles BUILD on instances they constructed, never on a bare global.

**Tolerant zip reading** — when the central-directory reader fails (bad CRC, damaged central directory, unreadable entry), a local-header walker extracts entries directly, ignoring CRCs. Pickle-bearing entries that still cannot be read, classically encrypted ones, are reported `PICKLE-ARCHIVE-UNINSPECTABLE` at high instead of sailing through as clean. Encrypted non-pickle entries (a password-protected text file) are not flagged.

The one remaining benchmark miss is an 8-byte file containing only a PNG header — not a pickle stream at all — left as a stated miss in docs/BENCHMARK.md rather than chased with a special case.

Install: `pip install pickle-sentry==0.6.0`
