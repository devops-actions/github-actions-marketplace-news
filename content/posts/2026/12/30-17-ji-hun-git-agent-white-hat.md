---
title: agent-white-hat scan
date: 2026-12-30 17:34:22 +00:00
tags:
  - ji-hun-git
  - GitHub Actions
draft: false
repo: https://github.com/ji-hun-git/agent-white-hat
marketplace: https://github.com/marketplace/actions/agent-white-hat-scan
version: v0.9.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action, agent-white-hat, is designed to scan and prevent potential security threats in projects cloned by AI agents. It checks for sensitive information exposure and unauthorized access, ensuring that the environment is secure before allowing any changes or installations. The action blocks suspicious activities and provides detailed reports on findings, helping users maintain a safe development workflow.
---


Version updated for **https://github.com/ji-hun-git/agent-white-hat** to version **v0.9.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agent-white-hat-scan) to find the latest changes.

## Action Summary

This GitHub Action, agent-white-hat, is designed to scan and prevent potential security threats in projects cloned by AI agents. It checks for sensitive information exposure and unauthorized access, ensuring that the environment is secure before allowing any changes or installations. The action blocks suspicious activities and provides detailed reports on findings, helping users maintain a safe development workflow.

## What's Changed


Your AI agent runs code from strangers. agent-white-hat reads it first. Now you can watch it do that. With [uv](https://docs.astral.sh/uv/) there is nothing to install:

```
uvx --from git+https://github.com/ji-hun-git/agent-white-hat@v0.9.0 pah demo
```

![An attack on an AI agent in ten steps, and the guard's answer to each: opening your cloud keys is asked about, sending them away, installing a hijacked package, running a stranger's script, switching the guard off and deleting your home folder are stopped, and ordinary work goes through](https://raw.githubusercontent.com/ji-hun-git/agent-white-hat/v0.9.0/docs/figures/demo-en-light.png)

Each step goes to the real guard. Nothing is run, sent or installed.

## If you use 0.8.0, please update

It had holes that somebody could have used against you. All of them are closed:

- The guard refused `rm -rf ~` and let `eval "rm -rf ~"` pass. We had a program make up 69,800 commands, asked the real bash and PowerShell which of their lines run, and put a harmful line in each of those places. 0.8.0 let 44% of them through, this version none. ([How it was measured](https://github.com/ji-hun-git/agent-white-hat/blob/v0.9.0/docs/red-team.md#round-20-a-command-inside-another-one))
- One short command could keep the guard busy until your agent went on without an answer.
- An agent that had been talked into it could switch the guard off by writing a file next to the guard's program.
- Where Microsoft Defender is switched off, `pah audit` called every folder malware.

## What is new

**Answers you can act on.** A report starts with the verdict and what to do about it, then shows the line that decided it. `--open` makes it a page in your browser. `pah session show latest --open` tells what your agent did and why it was stopped, and `pah live` shows each step while it happens. All of it in English and Korean.

**A gate in front of MCP servers.** `pah gate install` puts it between your agent and the server. A tool that changes after you accepted it is held back, orders hidden in an answer are marked as data, and a server gets no keys but its own. ([How it works](https://github.com/ji-hun-git/agent-white-hat/blob/v0.9.0/docs/gate.md))

**In and out with one command.** `pah install` shows what it would change and asks. `pah uninstall` takes all of it out again and leaves your settings as you wrote them.

**Faster.** The first scan of a freshly cloned project takes about a third of the time or less (vite 41 seconds before, now 10), and a step of your agent waits 0.11 seconds instead of 0.18.

## What it still gets wrong

- About one malicious skill in four gets past the scan, and one malicious package in five.
- The gate's own rules stopped 36 of 100 harmful messages by an author who had not seen it, and held up 10 of 100 ordinary ones. With a model on your own computer for a second look it was 83 and 13.
- On apps built with AI that it had never seen, seven in ten findings of the app check were false.
- The commands above are our own test. A trick that nobody here thought of may pass.

## Updating

```
pipx install --force git+https://github.com/ji-hun-git/agent-white-hat@v0.9.0
pah install --skills --mcp
```

Run `pah install` once more even if the guard is on already: its hooks are written in a safer way now, and on Windows it takes out the double ones that earlier versions left.

In Claude Code, run `/plugin marketplace update personal-anti-hack`. In CI, change the tag to `v0.9.0`.

Everything, item by item: [CHANGELOG.md](https://github.com/ji-hun-git/agent-white-hat/blob/v0.9.0/CHANGELOG.md)

