---
title: "Chock Governance Check"
date: 2027-01-02 02:48:54 +00:00
tags:
  - "open-coder-ai"
  - GitHub Actions
draft: false
repo: "https://github.com/open-coder-ai/chock"
marketplace: "https://github.com/marketplace/actions/chock-governance-check"
version: "v1.5.0"
dependentsNumber: "3"
actionType: "Composite"
actionSummary: "Chock is a policy compiler that helps developers enforce coding standards and best practices by automatically generating Git hooks or CI gates based on predefined policies. It ensures that the code written by agents does not include dangerous actions or potential security vulnerabilities before they are committed, reducing the risk of introducing errors or security flaws into the project."
---


Version updated for **https://github.com/open-coder-ai/chock** to version **v1.5.0**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/chock-governance-check) to find the latest changes.

## Action Summary

Chock is a policy compiler that helps developers enforce coding standards and best practices by automatically generating Git hooks or CI gates based on predefined policies. It ensures that the code written by agents does not include dangerous actions or potential security vulnerabilities before they are committed, reducing the risk of introducing errors or security flaws into the project.

## What's Changed

# Chock 1.5.0

**How to upgrade**

*You have Chock in a repository:*
1. `pip install chock==1.5.0`
2. For each policy you want newer: `chock add <id> --force`. Changes you made to a policy yourself are replaced.
3. `chock sync --repo . --ci`. It renews the hooks and Chock's GitHub check, which otherwise keeps running the old Chock. Leave `--ci` out if your
   repository has no such check and you don't want one: with it, Chock adds the workflow.
4. Commit the result.

Upgrade Chock before the policies: 1.4 does not know a setting that the new `scan-secrets` uses.

*You have plugins only:* update them in your client. Nothing else to do. To try the new `chock` plugin, uninstall the single plugins of the
same policies first, or each of them checks twice.

**Three plugins instead of dozens, if you want them**
- `chock`: the guards in one plugin. Every guard is off until you choose. The first session offers a recommended set, and every session
  start says what is on (not in Cursor, see below). Your team's choice can live in a committed file.
- `chock-guidance`: the advice texts, in three groups. It advises and does not block, and nothing in it runs.
- `chock-scanners`: the code scanners in one plugin.
- The per-policy plugins stay as they are and keep being published. Nobody has to move.
- For Claude Code, Codex, Copilot, Cursor and Devin. `chock-guidance` is built for every format.
- A plugin you build yourself from a selection (`chock install --selection`, the chock.sh builder) is different: every guard you picked is
  on from the first session, on every machine, also after a rebuild of one made with 1.4. Switch one off with `chock bundle off <id>`.
  An `off` that 1.4 ignored now counts.

**Less in the way of good work**
- `chock check` and `chock sync` no longer crash on a repository last synced before Chock 1.0. Versions 1.2.0 to 1.4.0 have this crash.
- `chock sync --committed`, which a session start runs by itself, now installs the git hooks only and leaves your repository's tracked files
  as they are. Before, an older or newer Chock on one machine rewrote them. Agent hook settings, MCP registration and the lock are written
  when a person runs `chock sync`.
- Merging `main` (or `master`) from `origin` into your branch is no longer refused because of test changes it already holds.
- When deleted test files are all it found, a person can confirm them at commit. An agent cannot, and the check on GitHub and the end of an
  agent's turn still refuse.
- The test check asks, instead of blocking, when tests look merged, moved or deleted with their code.
- A repository with only a Chock plugin no longer shows an untracked `.chock/`.

**Stronger**
- Command guards judge the folder the agent works in; from a Cursor plugin they judged the plugin's own folder.
- The test check also refuses a `return` put first in a test, a test renamed so that it is not run, dropped rows, and an assertion
  turned into a comment.
- The built-in protection of the on/off files covers more ways to delete or rewrite them.
- One policy's refused turn ends no longer use up another's.
- `chock sync --committed` refuses an agent when one of Chock's committed files was changed or deleted, and names the file.

**GitHub Copilot**
- Built on agentseam 0.6.0, which follows Copilot's documented hook format. A refusal and the session-start text were seen live, a question to
  you not yet.
- Copilot CLI now gets the text that says which guards are on.

**Cursor: one setting decides whether plugin guards run**
- Turn on Settings > Agents > Third-Party Imports > "Include Third-Party Plugins, Skills, and Other Configs" and restart Cursor fully. While
  it is off, Cursor loads a plugin's skills but runs none of its guards, and says nothing. This holds for the per-policy plugins too.
- Work in the editor window. By Cursor's own account its Agents Window runs no plugin hooks, and we have no tested way to get guards there.
- To check: ask the agent for a command that a switched-on guard refuses. If it runs, the guards are not running.

**Seen live, on Windows, 30 and 31 December 2026**

| | A guard stopped the command | The session start said what is on |
|---|---|---|
| Copilot CLI | yes | yes |
| Codex CLI | yes | yes |
| Devin CLI | yes | yes |
| Cursor, editor window, setting on | yes | no, Cursor did not ask for it |

One guard (`block-no-verify`) in the `chock` plugin was tried. VS Code, macOS and Linux were not tried live.

**For policy authors**
- `at_ci: block` beside `action: ask`: people are asked while they work, and the check on GitHub fails.
- `ask_on_changed_expected`: asks when only a test's expected value changed; in the check on GitHub and at the end of a turn it blocks.

**Known limits**
- The check on GitHub exists only in repositories where Chock's workflow is installed.
- Guards are a safety net for an agent that makes mistakes, not a wall against one that attacks. The README now says what to do before
  you use Chock on code you don't know.

Every change since 1.4.0: https://github.com/open-coder-ai/chock/compare/v1.4.0...v1.5.0

