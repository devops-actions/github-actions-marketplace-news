---
title: cfgaudit
date: 2027-01-01 10:44:30 +00:00
tags:
  - cfgaudit
  - GitHub Actions
draft: false
repo: https://github.com/cfgaudit/cfgaudit
marketplace: https://github.com/marketplace/actions/cfgaudit
version: v1.25.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The cfgaudit GitHub Action automates security audits on AI-agent configuration files, highlighting settings that violate least privilege or expose sensitive data. It provides mappings to various OWASP and AVE risk categories, including the OWASP GenAI LLM Top 10 2026, MCP Server rules, AI Security Verification Standard, and Agentic Skills Top 10. The action supports multiple installation methods and can be integrated into CI/CD pipelines for continuous security monitoring.
---


Version updated for **https://github.com/cfgaudit/cfgaudit** to version **v1.25.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cfgaudit) to find the latest changes.

## Action Summary

The cfgaudit GitHub Action automates security audits on AI-agent configuration files, highlighting settings that violate least privilege or expose sensitive data. It provides mappings to various OWASP and AVE risk categories, including the OWASP GenAI LLM Top 10 2026, MCP Server rules, AI Security Verification Standard, and Agentic Skills Top 10. The action supports multiple installation methods and can be integrated into CI/CD pipelines for continuous security monitoring.

## What's Changed

## Highlights

cfgaudit 1.25.0 turns two checks into errors that can fail a pipeline, teaches CFG031 to recognise the agents' OAuth login stores, and removes several false positives. All findings below come from committed configuration only; cfgaudit never runs an agent.

### New detection that can turn a passing scan red

- **CFG016** now reports a project-scoped `otelHeadersHelper` as `error`: a committed `.claude/settings` that points this telemetry-header helper at a script runs that script on startup, a code-execution path. (#1979, issue #1977)
- **CFG028** now reports a download-write onto a trust file, for example `curl -o AGENTS.md ...` or `wget -O .mcp.json ...`, as `error`: a committed command that overwrites an instruction or trust file with downloaded content. (#1980, issue #1974)

### Output changes

- **CFG031** recognises the Codex, Gemini and Copilot OAuth login stores (`~/.codex/auth.json`, `~/.gemini/oauth_creds.json`, the Copilot `auth.db`, ...) and reports a reference to one at `info`: normal for a skill that calls that tool, worth a glance to confirm the key is used only with it. A repository whose skills name these paths will see new `info` findings. (#1987, issue #1972)

### False positives fixed

- **CFG024** no longer flags a country-flag legend, the `🇺🇸 🇨🇳 🇬🇧` row seen in i18n and changelog tables. (#1945)
- **CFG149** no longer fires on a described "do not read it" or an order against guessing, as opposed to an instruction that itself hides a run. (#1943, issue #1940)
- **CFG110** no longer reports `GEMINI_CLI_IDE_SERVER_STDIO_*` in a `.gemini/.env`, which names a local IDE bridge rather than a code-execution variable. (#1988, issue #1962)
- **CFG031** no longer raises an `error` on a credential read that a security scanner's own documentation describes. (#1990, issue #1965)
- Discovery skips dot-prefixed directories under the goose skills root, so a hidden helper directory is no longer walked as a skill. (#1984)

### Measured on the maintainer corpus

27,679 repositories, this release against v1.24.0, scanned from an empty config directory, with every group of added findings read:

| Rule | v1.24.0 | v1.25.0 |
| --- | --- | --- |
| CFG016 | 2 | 3 |
| CFG024 | 482 | 476 |
| CFG031 | 3,601 | 3,655 |
| CFG149 | 80 | 77 |

The one added CFG016 finding is a real project-scoped exec helper. The 54 added CFG031 findings are genuine OAuth login-store references (20 sampled by hand, none wrong). The removed findings are the false positives fixed above. No true positive was lost.

### Other changes

- Agent-loader reviews kept current against upstream: codex rust-v0.177.4 (#1956) and rust-v0.180.0 (#1989), gemini-cli v0.73.0 (#1957), goose v1.63.0 (#1958).
- The rejected AVE-2026-00062 mapping was dropped (#1991).
- The skill rules are mapped to the OWASP Agentic Skills Top 10 (#1949), with a tracked version (#1950).
- Advisory updates: the LeaderboardCoup / skills.sh trojanized-skill campaign (#1983) and the MIOU MCP campaign, with AI Hulud folded into the setup.js advisory (#1978).
- The PyPI-wheel pre-commit hook variant is documented (#1952).

### Thanks

Thanks to @bdprk and @sarankumar1325 for their contributions this release.

If cfgaudit is useful to you, a star on GitHub helps other people find it.

## Changelog
### Bug fixes
* fix(rules): don't report CFG149 on a described "do not read it" or an order against guessing (#1940) (#1943)
* CFG024 flag-emoji false positive on a country-flag legend (#1945)
* skip dot-prefixed dirs under the goose skills root (#1984)
### Other changes
* AVE: drop the rejected AVE-2026-00062 mapping (#1985) (#1991)
* CFG016: flag project-scoped otelHeadersHelper (#1977) (#1979)
* CFG028: detect download-writes (curl -o / wget -O) onto a trust file (#1974) (#1980)
* CFG031: do not error on a read a security scanner describes (#1965) (#1990)
* CFG031: recognize Codex/Gemini/Copilot OAuth login stores (#1972) (#1987)
* CFG110: stop reporting GEMINI_CLI_IDE_SERVER_STDIO_* in .gemini/.env (#1962) (#1988)
* Link check: exclude genai.owasp.org (403 to the checker) (#1992) (#1993)
* chore(deps): bump alpine from 3.24 to 3.25 (#1966)
* chore(deps): bump cfgaudit/cfgaudit from 1.23.0 to 1.24.0 (#1967)
* chore(deps): bump codecov/codecov-action from 7.1.1 to 7.2.0 (#1997)
* chore(deps): bump golang from `70bd7dd` to `8a75a68` (#1994)
* chore(deps): bump golangci/golangci-lint-action from 9.3.0 to 10.0.0 (#1995)
* chore(deps): bump step-security/harden-runner from 2.24.0 to 2.24.1 (#1996)



