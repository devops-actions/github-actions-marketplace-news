---
title: Raivana MCP Scan
date: 2027-01-01 10:09:11 +00:00
tags:
  - michaelcgood
  - GitHub Actions
draft: false
repo: https://github.com/michaelcgood/raivana
marketplace: https://github.com/marketplace/actions/raivana-mcp-scan
version: v0.3.24
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  raivana is a tool that helps prevent the "lethal trifecta" of data leakage in AI agent sessions by identifying and rejecting calls that could send private data out. It scans MCP configurations to detect potential vulnerabilities, such as reading private data and untrusted text, and adds a pre-tool hook to CLI tools like Claude Code, Codex, Cursor, Gemini CLI, GitHub Copilot, Devin Desktop, etc., to block subsequent calls that might send sensitive information. The tool can be used locally without installation and provides guidance on which calls are safe or unsafe in an agent session.
---


Version updated for **https://github.com/michaelcgood/raivana** to version **v0.3.24**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/raivana-mcp-scan) to find the latest changes.

## Action Summary

raivana is a tool that helps prevent the "lethal trifecta" of data leakage in AI agent sessions by identifying and rejecting calls that could send private data out. It scans MCP configurations to detect potential vulnerabilities, such as reading private data and untrusted text, and adds a pre-tool hook to CLI tools like Claude Code, Codex, Cursor, Gemini CLI, GitHub Copilot, Devin Desktop, etc., to block subsequent calls that might send sensitive information. The tool can be used locally without installation and provides guidance on which calls are safe or unsafe in an agent session.

## What's Changed

**After upgrading, run `raivana guard install` again, and update the Claude Code plugin or Gemini CLI extension.** Upgrading the package alone doesn't fix guards that are already installed. Some policies you wrote yourself may need rewording before they load; the error lists the forms that work.


- **Security: a live policy accepts only sentences that Raivana can check.** Your own policy text could permit more than it said, with no
  warning: "AI agents can’t read messages" with a curly apostrophe permitted it, "AI agents may read customer records in Germany"
  permitted reading all of them, "Do not share messages externally" was skipped, and "AI agents cannot send anything if the session
  contains private data" never blocked anything. This affects policy text in `serve-authzen`, in
  the framework integrations' `policy=` and in `Guard`, not the bundled policies. A sentence must now have one of the forms in
  `examples/authzen/README.md`, and Raivana checks that the compiled rules decide exactly what it says. Any other sentence is an
  error that names it and lists the forms. **Many policies need rewording before they load again:** write one rule per sentence, and
  start a title or comment with `# `. Lists of people or things, times, amounts, "only" and "in production" are no longer accepted.
  `raivana translate` still accepts them, and warns when it left out a word that could matter.
- **Security: "internally" and "externally" are now read as the destination.** "AI agents may share messages internally" permitted
  sharing anywhere. This also changes denials: "must not share messages externally" refused all sharing, and now permits internal
  destinations if another sentence does.
- **Security: `serve-authzen` and `Guard` count a denial when the call leaves out a fact it needs**, or gives one that can't be read, about
  the resource or the environment. Raivana skipped "cannot send messages to external destinations" if the URL was missing or not
  text. If another sentence permitted the call, it ran. An MCP call can no longer name its own `destination` in the resource's
  properties. The policy tester and exported Rego and Cedar don't have this check.
- **Security: a "cannot" covers every meaning of its action.** "AI agents cannot post messages" didn't stop a tool whose catalog action is
  `share`, if another sentence permitted the call.
- **Security: `serve-authzen` and `Guard` don't start if a "cannot" means an item in the catalog but would miss it**, and another
  sentence permits that item. Such a denial never applied: "cannot delete documents" with the catalog type `file`, "cannot send
  messages" with the action `Send` or the type `notification`, or "cannot call tools", which covers only tools the catalog doesn't
  have. The same goes for an action the policy language doesn't have, such as `read_write`. The error says what to use.
  `serve-authzen` also refuses a "cannot" about a word that neither Raivana nor the catalog knows; `Guard` warns.
- **Both warn about a "cannot" that may cover less than you expect:** next to a type of your own, if it stops nothing the
  catalog has, for a kind of user that an MCP call doesn't give (`Guard` refuses it), and in a policy that also permits tools that
  are not in the catalog.
- **Security: a tool that its MCP server marks as destructive must be permitted as "delete" and as what the catalog says.** The mark
  replaced the catalog's action, so "cannot send anything" didn't stop such a tool if the policy permits deleting.
- **Security: "cannot read" also stops tools whose action is `fetch`**, and "cannot write" those whose action is `create`.
- **Security: a session flag that is not true or false is an error.** `serve-authzen` read `"private_data": "true"` as no private data. It
  now answers HTTP 400.
- **Security: a project's own `python3` no longer runs in place of the guard** in the Claude Code plugin and the Gemini CLI extension. Both
  start `python3` from `PATH`. With a project's virtual environment first on it, for example an active one, the project's file ran
  instead, and it could let every call through. They now start the system's own Python 3.9 or later, from
  folders such as `/usr/bin` and `/opt/homebrew/bin`, whatever `PATH` says. Without one they use `PATH`, but leave out the folders of
  the project, its repository and its worktrees. If no `python3` can run the guard, the call is blocked with a message. On Windows without Git
  Bash, and in Gemini CLI on Windows, the hook still takes the first one on `PATH`.
- **Security: Python starts the guard in isolated mode** (`-I -S`) in the plugin, the extension, `raivana guard install` and
  `raivana hook export`. With `PYTHONPATH=src`, for example, Python ran a `sitecustomize.py` from the project's `src` folder before the
  guard, and that file could end it. **Run `raivana guard install` again**, and `raivana hook export ... --install` if you use it;
  `raivana guard status` shows an older entry as out of date. The hook of `--scope project` is unchanged: its script is in the project,
  so whoever can change the project can change the guard.
- **Security: `raivana guard install` and `guard status` warn about it for `--scope project`.** Those hooks start plain `python3` too. They
  reported no problem if a good one came later on `PATH`, although the shell starts the first.
- **The Claude plugin's `/raivana:scan` and `/raivana:sync` need `raivana` installed.** They no longer download it with `uvx`. The
  hook still needs only `python3`. The plugin's README has the install and upgrade commands.
- **Linux packages.** Each GitHub release now has a `.deb` and an `.rpm` for x86-64 and arm64, with their own Python.


