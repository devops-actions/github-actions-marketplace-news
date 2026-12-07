---
title: AgentShield Security Gate
date: 2026-12-07 14:31:45 +00:00
tags:
  - RitualDev-Lab
  - GitHub Actions
draft: false
repo: https://github.com/RitualDev-Lab/AgentShield
marketplace: https://github.com/marketplace/actions/agentshield-security-gate
version: v0.2.3
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  AgentShield is a security tool that prevents the leakage of sensitive information such as environment variables, SSH keys, and shell commands by monitoring and filtering them before they are executed. It uses zero-runtime dependencies and operates at 100% local operation, making it air-gapped. AgentShield can redact secrets split across arbitrary chunks and multiline PEM blocks and provides sandbox preflight checks to ensure security.
---


Version updated for **https://github.com/RitualDev-Lab/AgentShield** to version **v0.2.3**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agentshield-security-gate) to find the latest changes.

## Action Summary

AgentShield is a security tool that prevents the leakage of sensitive information such as environment variables, SSH keys, and shell commands by monitoring and filtering them before they are executed. It uses zero-runtime dependencies and operates at 100% local operation, making it air-gapped. AgentShield can redact secrets split across arbitrary chunks and multiline PEM blocks and provides sandbox preflight checks to ensure security.

## What's Changed

## What's Changed
* chore(deps): bump typescript from 5.9.3 to 7.0.2 by @dependabot[bot] in https://github.com/RitualDev-Lab/AgentShield/pull/36
* ci(deps): bump actions/github-script from 7.0.1 to 9.0.0 by @dependabot[bot] in https://github.com/RitualDev-Lab/AgentShield/pull/37
* ci(deps): bump pnpm/action-setup from 4.0.0 to 6.1.1 by @dependabot[bot] in https://github.com/RitualDev-Lab/AgentShield/pull/38
* ci(deps): bump actions/upload-pages-artifact from 3.0.1 to 5.0.0 by @dependabot[bot] in https://github.com/RitualDev-Lab/AgentShield/pull/39
* ci(deps): bump actions/checkout from 4.2.2 to 7.0.1 by @dependabot[bot] in https://github.com/RitualDev-Lab/AgentShield/pull/40
* ci(deps): bump actions/setup-node from 4.2.0 to 7.1.0 by @dependabot[bot] in https://github.com/RitualDev-Lab/AgentShield/pull/41
* chore(deps): bump @types/node from 22.20.5 to 26.6.6 by @dependabot[bot] in https://github.com/RitualDev-Lab/AgentShield/pull/42
* ci(deps): bump docker/metadata-action from 5.6.1 to 6.2.0 by @dependabot[bot] in https://github.com/RitualDev-Lab/AgentShield/pull/43
* ci(deps): bump actions/upload-artifact from 4.6.1 to 7.0.2 by @dependabot[bot] in https://github.com/RitualDev-Lab/AgentShield/pull/44
* ci(deps): bump docker/setup-buildx-action from 3.8.0 to 4.4.1 by @dependabot[bot] in https://github.com/RitualDev-Lab/AgentShield/pull/46
* ci(deps): bump actions/deploy-pages from 4.0.5 to 5.0.1 by @dependabot[bot] in https://github.com/RitualDev-Lab/AgentShield/pull/47
* ci(deps): bump github/codeql-action/init from 3.28.10 to 4.39.3 by @dependabot[bot] in https://github.com/RitualDev-Lab/AgentShield/pull/45
* feat(demo): add team upgrade and cloud relay commercial callout by @divyanshujethi in https://github.com/RitualDev-Lab/AgentShield/pull/49
* ci(deps): bump actions/setup-python from 5.4.0 to 7.1.0 by @dependabot[bot] in https://github.com/RitualDev-Lab/AgentShield/pull/59
* chore(governance): add code of conduct, contributing, security, a11y, and issue templates by @divyanshujethi in https://github.com/RitualDev-Lab/AgentShield/pull/60
* chore(funding): add sponsor links and .github/FUNDING.yml by @divyanshujethi in https://github.com/RitualDev-Lab/AgentShield/pull/61
* feat(kernel): persistent zygote process pool (<0.10ms P99) & Linux eBPF CO-RE probes by @divyanshujethi in https://github.com/RitualDev-Lab/AgentShield/pull/62
* chore(release): add Changesets config to lock synchronized releases (Audit Phase 2) by @divyanshujethi in https://github.com/RitualDev-Lab/AgentShield/pull/63
* Phase 3: Ed25519 Hardware-Sealed Audit Ledger, Sandbox Doctor, Shared Core Redactor & Unified CLI by @divyanshujethi in https://github.com/RitualDev-Lab/AgentShield/pull/64
* Phase 5: Standardized 5-Tier /docs Documentation Hierarchy by @divyanshujethi in https://github.com/RitualDev-Lab/AgentShield/pull/65
* Phase 6 (SEC-02/05): Default --strict in GitHub Action, Reject Blanket .agentshieldignore & Fail-Closed Publish CI by @divyanshujethi in https://github.com/RitualDev-Lab/AgentShield/pull/66
* security(daemon): enforce SO_PEERCRED UID verification & authenticated POLICY_SET IPC (SEC-07) by @divyanshujethi in https://github.com/RitualDev-Lab/AgentShield/pull/67
* feat(cli,examples): unified ritual.policy.yaml orchestrator (agentshield up) & consolidated starters by @divyanshujethi in https://github.com/RitualDev-Lab/AgentShield/pull/68
* perf(benchmarks): reproducible 10k-call latency benchmark matrix & CI regression gate by @divyanshujethi in https://github.com/RitualDev-Lab/AgentShield/pull/69
* feat(examples): official AgentShield + DBShield E2B/Daytona cloud sandbox template by @divyanshujethi in https://github.com/RitualDev-Lab/AgentShield/pull/70
* docs(readme): HN/Reddit-ready above-the-fold, 10s demo & Charm VHS demo.tape by @divyanshujethi in https://github.com/RitualDev-Lab/AgentShield/pull/71
* docs(readme): embed live recorded terminal demo GIF (assets/demo.gif) by @divyanshujethi in https://github.com/RitualDev-Lab/AgentShield/pull/78
* feat(mcp): implement official McpServer with @modelcontextprotocol/sdk and stdio transport by @divyanshujethi in https://github.com/RitualDev-Lab/AgentShield/pull/79
* fix(security): resolve MCP registry security audit findings (Python CVEs, SIEM endpoint, dynamic ledger salt) by @divyanshujethi in https://github.com/RitualDev-Lab/AgentShield/pull/80
* fix(security): bump langchain-core>=1.8.3, langgraph>=1.2.23, pytest>=9.2.0 by @divyanshujethi in https://github.com/RitualDev-Lab/AgentShield/pull/81
* chore(registry): update namespace to io.github.RitualDev-Lab/agentshield by @divyanshujethi in https://github.com/RitualDev-Lab/AgentShield/pull/82
* ci(dependabot): ignore broken ossf/scorecard-action 2.6.0 by @Ritual-Dev-Git in https://github.com/RitualDev-Lab/AgentShield/pull/86
* fix(ci): align all codeql-action references to v4.39.4 & group Dependabot updates by @Ritual-Dev-Git in https://github.com/RitualDev-Lab/AgentShield/pull/90
* ci(deps): bump actions/upload-artifact from 6.0.0 to 7.0.2 by @dependabot[bot] in https://github.com/RitualDev-Lab/AgentShield/pull/83
* ci(deps): bump sigstore/cosign-installer from 3.7.0 to 4.1.3 by @dependabot[bot] in https://github.com/RitualDev-Lab/AgentShield/pull/84
* fix(sdks): resolve PyPI/crates.io name collisions & add Rust/Go SDK CI by @Ritual-Dev-Git in https://github.com/RitualDev-Lab/AgentShield/pull/91
* docs(phase3): add MCP client config snippet and CHANGELOG by @Ritual-Dev-Git in https://github.com/RitualDev-Lab/AgentShield/pull/92
* feat(phase5): add Python py.typed marker, classifiers, and framework extras by @Ritual-Dev-Git in https://github.com/RitualDev-Lab/AgentShield/pull/93
* ci(deps): bump anchore/sbom-action from 0.24.3 to 0.24.4 by @dependabot[bot] in https://github.com/RitualDev-Lab/AgentShield/pull/98
* ci(deps): bump sigstore/cosign-installer from 4.1.3 to 4.1.4 by @dependabot[bot] in https://github.com/RitualDev-Lab/AgentShield/pull/97
* ci(deps): bump the codeql-action group across 1 directory with 3 updates by @dependabot[bot] in https://github.com/RitualDev-Lab/AgentShield/pull/96
* ci(deps): bump actions/setup-go from 5 to 7 by @dependabot[bot] in https://github.com/RitualDev-Lab/AgentShield/pull/95
* chore(deps): bump @types/node from 26.6.6 to 26.6.11 by @dependabot[bot] in https://github.com/RitualDev-Lab/AgentShield/pull/94
* feat: Phases 1-5 security, CI, SSO/RBAC, observability/KMS & compliance/HA upgrades by @divyanshujethi in https://github.com/RitualDev-Lab/AgentShield/pull/99
* feat(demo,docs): add 45s disaster demo, recording & Team Rollout SOC 2 CTA by @divyanshujethi in https://github.com/RitualDev-Lab/AgentShield/pull/100
* fix(seo): unify SEO, AEO, AIO, and GEO metadata and discovery by @divyanshujethi in https://github.com/RitualDev-Lab/AgentShield/pull/101
* fix(pages): include hidden .well-known files in GitHub Pages deploy by @divyanshujethi in https://github.com/RitualDev-Lab/AgentShield/pull/102
* docs(seo): AEO quickstarts, comparison tables, FAQs, OG cards & sameAs by @divyanshujethi in https://github.com/RitualDev-Lab/AgentShield/pull/103
* fix(security): close streaming cut, shell reader/path, and MCP resources/read bypasses by @divyanshujethi in https://github.com/RitualDev-Lab/AgentShield/pull/104
* chore(release): prepare v0.2.3 and align security disclosure policy by @divyanshujethi in https://github.com/RitualDev-Lab/AgentShield/pull/105
* ci(release): build dist bundles before running test suite by @divyanshujethi in https://github.com/RitualDev-Lab/AgentShield/pull/106
* ci(release): fix softprops/action-gh-release v2.2.1 SHA by @divyanshujethi in https://github.com/RitualDev-Lab/AgentShield/pull/107

## New Contributors
* @Ritual-Dev-Git made their first contribution in https://github.com/RitualDev-Lab/AgentShield/pull/86

**Full Changelog**: https://github.com/RitualDev-Lab/AgentShield/compare/v0.2.2...v0.2.3
