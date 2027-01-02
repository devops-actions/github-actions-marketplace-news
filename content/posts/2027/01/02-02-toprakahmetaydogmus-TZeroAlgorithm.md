---
title: "T-Zero Architecture & Quality Guard"
date: 2027-01-02 02:46:46 +00:00
tags:
  - "toprakahmetaydogmus"
  - GitHub Actions
draft: false
repo: "https://github.com/toprakahmetaydogmus/TZeroAlgorithm"
marketplace: "https://github.com/marketplace/actions/t-zero-architecture-quality-guard"
version: "v13.4.6"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "T-Zero is an open-source local-first AST context-pruning engine, MCP server, and security core that optimizes LLM token waste by up to 94.5%. It automates the deployment of Claude Code, Cursor, Windsurf, VS Code, Cline, Antigravity IDE, and Zed out-of-the-box, reducing cloud upload costs. Users can get a license for commercial use or access Pro features, and there are live savings proofs and benchmark hubs available to demonstrate its efficiency."
---


Version updated for **https://github.com/toprakahmetaydogmus/TZeroAlgorithm** to version **v13.4.6**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/t-zero-architecture-quality-guard) to find the latest changes.

## Action Summary

T-Zero is an open-source local-first AST context-pruning engine, MCP server, and security core that optimizes LLM token waste by up to 94.5%. It automates the deployment of Claude Code, Cursor, Windsurf, VS Code, Cline, Antigravity IDE, and Zed out-of-the-box, reducing cloud upload costs. Users can get a license for commercial use or access Pro features, and there are live savings proofs and benchmark hubs available to demonstrate its efficiency.

## What's Changed

# TZeroAlgorithm v13.4.6 Release Notes

## Highlights

- **Public Aggregate Savings Proof (`/api/savings`):** Opt-in only (`TZERO_SAVINGS_PROOF=1`), zero source code / paths / emails / IPs / IDs — strictly 3 anonymous numeric counters (`raw_tokens`, `pruned_tokens`, `saved_usd`). Includes 60s CDN cache to protect free-tier Redis quota.
- **Security & Privacy Disclosures:** Updated `benchmark-site/privacy.html` and `benchmark-site/kvkk.html` with explicit opt-in `/api/savings` disclosures, plus localized TR/EN/JA/ZH notices (`get_disclosure_notice`), one-time consent prompt (`prompt_consent_once`), and settings toggle (`set_proof_consent`). Zero IP addresses, source code, paths, emails, or device IDs are ever collected.
- **Optional Local AI Security Advisor (`tzero/local_ai_security.py`):** Hardware-aware Ollama model recommender (`3b`/`7b`/`14b`/`32b` based on VRAM/RAM), opt-in setup plan, and automatic secret redaction before building local security prompts.
- **Live Site & README Proof Band:** Displays live aggregate token/USD savings on `https://tzero-indol.vercel.app/` with direct `Verify JSON` and `GitHub Repo` links.
- **CI Test Hardening:** Removed hardcoded `v12.` / `11.` checks in `test_promo.py`, `test_hybrid_benchmark_parity.py`, and `test_local_ci.py` for clean semver releases.

