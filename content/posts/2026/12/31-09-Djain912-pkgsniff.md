---
title: pkgsniff
date: 2026-12-31 09:52:29 +00:00
tags:
  - Djain912
  - GitHub Actions
draft: false
repo: https://github.com/Djain912/pkgsniff
marketplace: https://github.com/marketplace/actions/pkgsniff
version: v0.4.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  pkgsniff is an AI-safe package manager that checks every package against its registry before installing. It blocks packages that don't exist or are potentially harmful, helping developers avoid issues like slopsquatting and typosquatting. The action is available as a GitHub Action for easy integration into CI/CD pipelines.
---


Version updated for **https://github.com/Djain912/pkgsniff** to version **v0.4.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pkgsniff) to find the latest changes.

## Action Summary

pkgsniff is an AI-safe package manager that checks every package against its registry before installing. It blocks packages that don't exist or are potentially harmful, helping developers avoid issues like slopsquatting and typosquatting. The action is available as a GitHub Action for easy integration into CI/CD pipelines.

## What's Changed


### Security

- A registry redirect to another origin no longer carries the `Authorization`, `Proxy-Authorization` or `Cookie` header.
- The agent hooks block more ways around pkgsniff: an abbreviated or clustered registry flag after `pkgsniff <package manager>` (`--reg=<url>`, `-qi<url>`), `--config.registry=` for pnpm, `setx CLAUDECODE 0` (and `AI_AGENT`, `PKGSNIFF_AGENT`, through `SetEnvironmentVariable` or `reg add HKCU\Environment`), `npx pkgsniff@<an older version>`, and a quoted Windows path such as `"C:\Users\me\AppData\Roaming\npm\npm.cmd" install x`, whose backslashes were read as escapes. They also block setting `PIP_TRUSTED_HOST`, `PIP_NO_BINARY`, `UV_NO_BINARY`, `UV_INSECURE_HOST`, `npm_config_strict_ssl`, `POETRY_REPOSITORIES_<name>_URL`, `POETRY_CONFIG_FILE` or `NODE_TLS_REJECT_UNAUTHORIZED`, and writing an MCP config or an agent's settings with `truncate`, `patch`, `perl -i`, `curl -o` or `wget -O`.
- Install and one-off tool commands refuse more flags that point the package manager at another config or registry: `--config.<key>` (pnpm), `-c`/`--config` (Bun), `--use-yarnrc` (Yarn), `--config-file` and `--allow-insecure-host` (uv), and `--script-shell` (npm). `npx ../../file` is no longer taken for one of the project's own bins.
- A partial edit of `.npmrc`, `pip.conf` or another registry config is replayed against the file, so changing only the value of `registry=` is caught. An edit that changes pkgsniff's hook timeout or type in an agent's settings is blocked, and so is any edit of a settings file pkgsniff can't read. Reordering a hook's keys is not a change.
- The Copilot hook blocks a tool call whose arguments aren't valid JSON, instead of letting it run.
- `claude mcp add -e` and `claude mcp add-json` with an `env` entry that moves the registry (`npm_config_registry`, `UV_INDEX_URL`...) are blocked.
- Edits that add packages through npm `overrides`, Yarn `resolutions` or `pnpm.overrides` (including `parent>child` selectors), `[build-system] requires`, or uv's `override-dependencies` and `constraint-dependencies` are checked, and a git or URL override is blocked.
- `privateNames` patterns are matched in linear time; before, a crafted pattern in a cloned repository's `.pkgsniff.json` could hang pkgsniff. A project file you haven't trusted can add at most 1,000 names of up to 256 characters.
- TOML nested more than 64 levels deep is refused instead of overflowing the stack. The MCP server remembers at most 1,000 cancelled requests. Registry answers can't set `__proto__` on pkgsniff's objects. `pkgsniff maven add --scope` takes only Maven's scopes.
- On Windows, `cmd.exe` runs the install with delayed expansion off, so an argument such as `a!PATH!b` is passed as typed.
- `bun.lock` entries with a blank registry and `pnpm-lock.yaml` entries with only an integrity hash follow the project's default registry (`.npmrc`, `bunfig.toml`): when it is private, `pkgsniff audit` and `pkgsniff ci` skip them instead of sending their names to OSV.dev. `pkgsniff audit` also reads the `.npmrc` next to each lockfile in a monorepo. `http://rubygems.org` (plain HTTP) no longer counts as rubygems.org.

### Fixed

- `new-install-script` blocks an npm release that adds a lifecycle hook (say `preinstall`) when the release before had a different one. A hook renamed with the same command, or a changed command, is not flagged.
- `vulnerabilities` reads the severity from a CVSS v3 vector when the advisory gives no grade, so a critical hole with only a vector blocks.
- A malware report's versions are compared by the registry's rules: PyPI `2.0` is `2.0.0`.
- PyPI extras: `requests[socks]` checks the dependencies the extra pulls in, whatever case or separators the metadata uses for the extra's name.
- PyPI wheels: on Linux, musllinux wheels count only on musl and manylinux wheels only on a new enough glibc. An environment marker with an unbalanced parenthesis is no longer read as false.
- When PyPI or rubygems.org dependency metadata can't be read, `dependencies` and `new-dependencies` warn instead of passing silently.
- RubyGems: an empty file list in the wrong shape is an error, not a gem without code, and `my_extconf.rb` or `extconf_win.rb` counts as a native extension.
- npm: an empty `attestations` object is not signed provenance.
- `uvx --with "requests>=2,<3"` keeps the version range whole.


