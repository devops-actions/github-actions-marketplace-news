---
title: agent-soc session audit
date: 2026-12-31 09:32:01 +00:00
tags:
  - cynkai
  - GitHub Actions
draft: false
repo: https://github.com/cynkai/agent-soc
marketplace: https://github.com/marketplace/actions/agent-soc-session-audit
version: v0.5.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **Summary:**
  
  agent-soc is a powerful tool that helps users monitor and audit their coding agents by analyzing their logs. It identifies sensitive information, credentials, data exfiltration attempts, and potential security breaches in real-time. The action can stop dangerous commands before they execute and provides a detailed log of all sessions, including the commands run, secrets printed, and data sent or deleted. It supports multiple coding agents like Claude Code, Codex, OpenCode, Gemini CLI, Copilot CLI, and Cline/Roo Code, and it does not require any setup.
---


Version updated for **https://github.com/cynkai/agent-soc** to version **v0.5.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agent-soc-session-audit) to find the latest changes.

## Action Summary

**Summary:**

agent-soc is a powerful tool that helps users monitor and audit their coding agents by analyzing their logs. It identifies sensitive information, credentials, data exfiltration attempts, and potential security breaches in real-time. The action can stop dangerous commands before they execute and provides a detailed log of all sessions, including the commands run, secrets printed, and data sent or deleted. It supports multiple coding agents like Claude Code, Codex, OpenCode, Gemini CLI, Copilot CLI, and Cline/Roo Code, and it does not require any setup.

## What's Changed

## agent-soc v0.5.1

Secret detection knows the keys of over 70 services instead of seven.

**Please update if you share reports, replays or answers of the MCP server.** Until now, many keys were not masked when they stood alone in a text, without a name such as `API_KEY=` in front.

```sh
uvx agent-soc@latest scan --since 7d --source all
```

PyPI: https://pypi.org/project/agent-soc/0.5.1/

### Fixed

- Keys of Gemini, OpenCode, OpenRouter, Groq, xAI, Hugging Face, GitLab, npm, PyPI, Docker, Telegram and [many others](https://github.com/cynkai/agent-soc/blob/v0.5.1/docs/rules.md#key-formats) are found and masked by their form, and reported as high instead of medium.
- So are the `GITHUB_TOKEN` of GitHub Actions, which has a new format since April 2026, and the addresses of Slack and Discord webhooks.
- Keys are found next to letters of another language, as in `키는 sk-...입니다`, and at the start of a line in a JSON string.
- The names of SSH algorithms, such as `sk-ssh-ed25519-cert-v01@openssh.com`, are not reported as an OpenAI key.
- A crafted text of one megabyte could stop a scan for minutes. It takes less than a second now.

### Before you upgrade

- An existing baseline does not cover the keys that are found by their form now, so a CI gate with `--fail-on high` can stop. Look at the report first, and write a new baseline.

### Checked on real work

- In the logs of one developer, 16 calls had printed a real key: 0.5.0 reported 4 of them as high, 0.5.1 reports all 16.
- No false alarm from a new format in 5,027 real sessions, or in 942 MB of installed public software.

[All changes](https://github.com/cynkai/agent-soc/blob/v0.5.1/CHANGELOG.md#051---2026-12-31)

