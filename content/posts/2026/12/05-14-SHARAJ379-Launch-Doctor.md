---
title: Launch Doctor
date: 2026-12-05 14:25:30 +00:00
tags:
  - SHARAJ379
  - GitHub Actions
draft: false
repo: https://github.com/SHARAJ379/Launch-Doctor
marketplace: https://github.com/marketplace/actions/launch-doctor
version: v0.4.4
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Launch Doctor is a tool that performs a pre-launch checkup on apps to identify common problems that can hurt them after deployment. It automates the identification of potential security issues, such as leaked API keys and database permissions, and provides fix prompts directly in AI assistants like Claude Code or Lovable. The action is designed for developers who work with AI coding tools and may not always read their generated code, offering a quick and concise way to ensure their app is secure and ready for launch.
---


Version updated for **https://github.com/SHARAJ379/Launch-Doctor** to version **v0.4.4**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/launch-doctor) to find the latest changes.

## Action Summary

Launch Doctor is a tool that performs a pre-launch checkup on apps to identify common problems that can hurt them after deployment. It automates the identification of potential security issues, such as leaked API keys and database permissions, and provides fix prompts directly in AI assistants like Claude Code or Lovable. The action is designed for developers who work with AI coding tools and may not always read their generated code, offering a quick and concise way to ensure their app is secure and ready for launch.

## What's Changed


A security and usability release from the December 2026 audit ([docs/audits/2026-12-audit.md](docs/audits/2026-12-audit.md)). It changes no rule, severity, finding id or grade: the 50 apps of the corpus scan exactly as before.

### Security

- **A project that ships with its `.git` folder can no longer run a program through a git submodule.** `--changed`, the MCP `rescan` tool (with no ids or paths) and the Cursor stop hook ran `git diff HEAD`, which runs `git status` inside every checked-out submodule, where a filter driver from the submodule's own config could run. Every `git diff` and `git log` now passes `--ignore-submodules=all`. The plain scan, `--staged` and `--history` were not affected.
- **No file is written through a folder that is a link.** `--report`, `init` and `init --hooks` wrote through a `.launchdoctor`, `.github`, `.claude` or `.cursor` that was a symlink (or a junction on Windows) to another folder. They now refuse it, as `--record` already did.
- **MCP tools no longer follow a link out of the project folder.** A link inside the folder the server started in, leading outside it, let `scan_project` and the other tools with a `path` read the outside folder. The real paths are now compared.
- **Two regular expressions could keep a scan running for minutes** on one very long line in an env file (a 900 KB `EMAIL_FROM=` value, or a long run of spaces after a secret-sounding name). Both are now linear.
- The release workflow now runs the tests in a job with read-only permissions. Only the publish job holds `contents: write` and `id-token: write`, and it installs with `--ignore-scripts`.

### Fixed

- `explain <n>` explained a different finding than number n in the report when the email DNS check had found something, because it scanned offline while the report and `prompt` do not. It now scans like `prompt`, and accepts `--offline` and `--domain` (0.4.3 refused `explain --offline`).
- `prompt` and `explain` in a folder with no project files said "found nothing to fix". They now say that no project files were found, and where to run it.
- `init` and `init --hooks` crashed with a stack trace when a file could not be written (a read-only folder, a file where a folder should be). They now say which file and why, and exit with code 2. A hook file that cannot be written is skipped and the others are still set up.
- The hint under `explain` is a command you can paste: `npx`, and the folder quoted.
- `--fail-on` without `--ci` now says on stderr that it was ignored. `--` ends the options, so a folder whose name starts with `-` can be given.

### Added

- When the folder has no `package.json` (or similar) of its own but holds several projects, as a home folder or the Desktop does, the short report ends with a note naming them and how to check one, because the grade mixes them. It is not shown for a workspace root (`pnpm-workspace.yaml`, `workspaces` in `package.json`, `turbo.json`, `nx.json` or `lerna.json`). `--json` is unchanged.
- On Windows, `init --mcp` prints `claude mcp add launch-doctor -- cmd /c npx -y launch-doctor@0.4 mcp`: a program that starts `npx` without a shell can't find it there. The README and `docs/ai-tools.md` show it. The version range is written without `^`, which cmd.exe drops.
- `launch-doctor mcp --help` lists all seven tools and the pinned setup commands.
- The December 2026 audit report, `docs/audits/2026-12-audit.md`, with its follow-ups.

### Changed

- The "no colour without a terminal" test runs the CLI in a child process with `FORCE_COLOR`, `CLICOLOR_FORCE` and `NO_COLOR` removed, so it no longer fails on a machine that sets them. The suite now has 430 tests.
- SECURITY.md describes what the MCP tools do (no network except `scan_url`, only inside their folder), every file Launch Doctor writes, and submodules. CONTRIBUTING.md notes that `npx launch-doctor` inside the repository cannot run the published package, and how to register the working copy's MCP server as `launch-doctor-dev`.
- **README demo GIF** is now generated with [VHS](https://github.com/charmbracelet/vhs) from `docs/demo/demo.tape`: `npx launch-doctor --demo`, then `npx launch-doctor prompt 1 --demo`. A manual "Demo GIF" workflow regenerates it after a release and opens a pull request. The README loads it from an absolute GitHub URL, so it also shows on npm. VHS is not a package dependency. The old `assets/` tape and sample app are removed, and so is `assets/demo.gif`: the README now shows the new GIF, `docs/demo/demo.gif`. The 0.4.3 README on npm still loads the old file, so that page shows no image until 0.4.4 is published.
- The README's "Example output" matches the current short report (the `--demo` intro line, and the `--report` Next line on real projects).



