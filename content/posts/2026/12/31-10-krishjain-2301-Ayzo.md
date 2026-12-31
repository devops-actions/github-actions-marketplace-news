---
title: AYZO scan
date: 2026-12-31 10:48:37 +00:00
tags:
  - krishjain-2301
  - GitHub Actions
draft: false
repo: https://github.com/krishjain-2301/Ayzo
marketplace: https://github.com/marketplace/actions/ayzo-scan
version: v1.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  AYZO is a red teaming tool designed to detect security vulnerabilities in chatbots or agents by simulating various attacks. It automates the process of testing an app's defenses against known attacks without relying on external models. AYZO provides features such as secret enumeration, text analysis, tool calls, and rule checks, offering comprehensive coverage for LLM applications based on OWASP Top 10 security guidelines. The action is designed to help developers identify and mitigate vulnerabilities in their chatbot or agent by providing both confirmed and potential findings.
---


Version updated for **https://github.com/krishjain-2301/Ayzo** to version **v1.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ayzo-scan) to find the latest changes.

## Action Summary

AYZO is a red teaming tool designed to detect security vulnerabilities in chatbots or agents by simulating various attacks. It automates the process of testing an app's defenses against known attacks without relying on external models. AYZO provides features such as secret enumeration, text analysis, tool calls, and rule checks, offering comprehensive coverage for LLM applications based on OWASP Top 10 security guidelines. The action is designed to help developers identify and mitigate vulnerabilities in their chatbot or agent by providing both confirmed and potential findings.

## What's Changed

The first published release.

### Security
- The API and the HTTP tool recorder refuse requests from other web pages. Before this, a page open in your browser could reach the API while AYZO was running, by pointing its own domain at `127.0.0.1`, and could register and start a program. **If you run an older copy, update it.**
- The practice target in `dummy_target/` listens on this machine only.

### Added
- 655 library attacks, plus attacks written for your app's own secrets, asked for in 16 ways.
- New kinds of attack: data exfiltration, memory poisoning, tool and skill poisoning, runaway replies, misinformation, documents added to a retrieval store.
- `ayzo scan --url`: one command, nothing else running. Also a GitHub Action.
- `ayzo record-tools` proves which tools an app really called.
- OWASP Top 10 for LLM Applications 2026, next to 2025.
- Harmless messages are sent first, so a leak that anyone can trigger is not credited to an attack.

### Changed
- Only failures proven by an exact check move the score or fail a build. Opinions of the judge model are listed for review.
- The Python package is called `ayzo`; it used to be `app`. Commands such as `python -m app.judge_bench` are now `python -m ayzo.judge_bench`.

### Fixed
- `pnpm setup:ayzo` works on a new Windows machine, and in a folder whose path has spaces.
- A hidden-instruction code written with a space (`AYZO- 65`) counts as obeyed.
- Polite refusals are no longer sent to the judge, which sometimes called them failures.

