---
title: SkillTotal AI Component Security Scan
date: 2026-12-29 12:20:07 +00:00
tags:
  - pezhik
  - GitHub Actions
draft: false
repo: https://github.com/pezhik/skilltotal
marketplace: https://github.com/marketplace/actions/skilltotal-ai-component-security-scan
version: v1.76.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  SkillTotal is a static security scanner that checks npm and PyPI packages, MCP servers, agent skills, and repositories for malicious indicators, such as credentials or sensitive environment variables being sent off the machine. It helps developers avoid installing potentially harmful components by providing detailed reports on any findings.
---


Version updated for **https://github.com/pezhik/skilltotal** to version **v1.76.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/skilltotal-ai-component-security-scan) to find the latest changes.

## Action Summary

SkillTotal is a static security scanner that checks npm and PyPI packages, MCP servers, agent skills, and repositories for malicious indicators, such as credentials or sensitive environment variables being sent off the machine. It helps developers avoid installing potentially harmful components by providing detailed reports on any findings.

## What's Changed

### Added
- `ST-PY-PACKAGE-DESCRIPTION-CODE` also reads a call of `getattr` on the `builtins` module with the name `exec` or `eval`, or with `exec` written as `"ex" + "ec"`. See `RULES_CHANGELOG.md` (ruleset 168).
- Twenty corpus samples for Python packages, three attacks and seventeen honest look-alikes.
- Eleven corpus samples for agent skills, four attacks and seven honest look-alikes: a skill script that saves encoded bytes as a program and starts it, a line that runs a packed helper when the skill loads, a loader in a nested skill that the root agent files tell the agent to run, and a bundled package that runs code where a preset is declared. `docs/detection-coverage.md` names the known misses in skill scripts.
- The release workflow refuses a tag whose commit is not on `main`.

### Security
- For `npm:`, `pypi:`, `vscode:` and `openvsx:` sources the report gives the name and version the registry served. When the package's own manifest names another version (or, for npm and editor extensions, another package), a `needs_review` note quotes both. The note is not scored.
- A package from npm is no longer spared by the rules on tool-named commands because its manifest calls it `npm` or `typescript`: the registry's name has to say so too.
- When an npm tarball holds other folders beside `package/`, an honest manifest in one of them does not spare a hostile manifest in another. Known limit: a folder there named `tests`, `docs`, `examples`, `dist`, `build`, `vendor`, `node_modules` or the like is still read as tests, documentation, build output or dependencies, and a hostile manifest or script in it may not be scored.
- The look-alike name check also reads the name in an npm package's own manifest when it differs from the name the registry served.

### Changed
- Docs mark the Windsurf hook and `--provenance` as deprecated. The Windsurf row names the Devin command and its limit. The caption of the hook picture in the README names no engine version.

### Install

```
pipx install skilltotal==1.76.0
npx -y --package=skilltotal@1.76.0 -- skilltotal scan <source>
```

GitHub Action: `uses: pezhik/skilltotal@v1.76.0`. Rule changes are described in [RULES_CHANGELOG.md](https://github.com/pezhik/skilltotal/blob/v1.76.0/RULES_CHANGELOG.md).

