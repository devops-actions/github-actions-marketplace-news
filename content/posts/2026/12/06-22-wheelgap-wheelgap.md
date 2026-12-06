---
title: wheelgap
date: 2026-12-06 22:27:28 +00:00
tags:
  - wheelgap
  - GitHub Actions
draft: false
repo: https://github.com/wheelgap/wheelgap
marketplace: https://github.com/marketplace/actions/wheelgap
version: v0.19.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **Summary of the GitHub Action:**
  
  wheelgap is an open-source tool designed to help developers identify and manage dependencies that need compilation during installation, especially when using Python virtual environments on platforms without precompiled binaries. It provides automated feedback on which packages might require building from source and suggests commands for resolving these issues by either upgrading to official releases or downloading unofficial wheels built specifically for the target platform. This tool helps optimize build times and reduce dependency-related errors in production deployments.
---


Version updated for **https://github.com/wheelgap/wheelgap** to version **v0.19.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/wheelgap) to find the latest changes.

## Action Summary

**Summary of the GitHub Action:**

wheelgap is an open-source tool designed to help developers identify and manage dependencies that need compilation during installation, especially when using Python virtual environments on platforms without precompiled binaries. It provides automated feedback on which packages might require building from source and suggests commands for resolving these issues by either upgrading to official releases or downloading unofficial wheels built specifically for the target platform. This tool helps optimize build times and reduce dependency-related errors in production deployments.

## What's Changed

0.19.0 puts wheelgap where coding agents install packages: the Claude Code plugin now checks a package before the agent adds it, and the Action's pull request comment ends with a prompt an agent can follow to fix the new gap.

## New

- **A check before your agent installs a package** (#945, thanks @AdityaSreevatsaK). The Claude Code plugin has a `PreToolUse` hook. When the agent is about to run a plain `uv add`, `uv pip install`, `pip install`, `poetry add` or `pdm add` of package names, the hook checks them for your project's Pythons and platforms (from `[tool.wheelgap]`, else read from your CI and Dockerfiles) and tells the agent which ones would build from source and which release has the wheel:

  ```console
  pydantic_core 2.27.0: no wheel for Python 3.14 on linux-x86_64; 2.35.0 has one
  ```

  For a dependency it names what brings it in rather than a release, since that package may pin it: `uv add pydantic==2.10.0` gets `pydantic_core (needed by pydantic) 2.27.0: no wheel for Python 3.14 on linux-x86_64`.

  It reads past the flags agents add most (`uv add --dev`, `--group`, `--optional`, `pip install -U` and `-q`) and a leading `cd backend &&` inside the project (#965, thanks @AdityaSreevatsaK). It only advises: it never blocks or changes the install, gives up after 20 seconds, and stays quiet for other options, URLs or shell syntax, for a private index, and when it can't tell your targets. Install the plugin as in [the agents page](https://wheelgap.github.io/wheelgap/agents/); it needs `python3` 3.11 or newer and uv.

- **A prompt for a coding agent in the Action's comment** (#944, thanks @AdityaSreevatsaK). When `compare-to` fails a pull request on a new gap that an official upgrade closes, the comment ends with a collapsed **Prompt for a coding agent**: the exact upgrade steps, then the `wheelgap diff` command, with the gate's own arguments, that checks them. Only upgrades wheelgap has an exact command for go in, never gap wheels, and file names from the pull request are only repeated when they're plain paths. `wheelgap diff --fix --json` now has `fix_commands` too.

- **Fortran in `--build-info`** (#943, thanks @sugarzzzcccsss). When a package has to build and its sdist's `meson.build` or `CMakeLists.txt` declares Fortran (SciPy 1.10 to 1.16 do), `--explain --build-info` lists a Fortran compiler in its build needs, and `--fix --build-info` names the packages to install with the C compiler: `apk add --no-cache build-base gfortran` on Alpine, `apt-get update && apt-get install -y build-essential gfortran` on Debian or Ubuntu, `dnf install -y gcc gcc-c++ make gcc-gfortran` on RHEL or Amazon Linux.

- **`pip install -r requirements.txt` with PyTorch's index in a Dockerfile** (#948, thanks @Aditi2354). `--dockerfile-inputs` now reads a `RUN pip install -r FILE --index-url https://download.pytorch.org/whl/cpu` (or `--extra-index-url`) line: every package in the file is `unknown`, since pip may take it from PyTorch's index, instead of the whole Dockerfile being refused.

## Fixed

- **Ranges fall back the same way everywhere** (#946, thanks @kunalkshah1). 0.18.0's rule (a range whose newest release has no file for a platform is `unknown` when an older release in the range would install) now also holds in the Python API, for several requirement lines under different markers, and for hash-pinned ranges, on PyPI and on `--index-url`. Each Python keeps its own fallback, so `-p 3.12,3.13` no longer says `missing` on 3.13 because 3.12 had none.
- **A pinned requirement with `--hash` on `--index-url`** (#959, thanks @Franky100-pig) now leaves out the files whose hash isn't listed, as pip does and as PyPI's JSON path already did, so a platform with only an unlisted wheel says `missing` rather than `wheel`.
- **`wheelgap diff --fix` and the Action's comment read a locked package's pin on a gap package** (#960), as `wheelgap uv.lock --fix` already did: a pull request that locks `pydantic==2.10.0` (which pins `pydantic-core==2.27.0`) is told to upgrade or relax pydantic first, not to run `uv lock --upgrade-package pydantic-core`, which moves nothing. The comment's Fix column names the holder too: `no fix yet: 2.35.0 has the wheel, but pydantic requires pydantic-core==2.27.0; upgrade or relax pydantic first` (and `--json` has it as `held_by`).
- **A `-r` or `-c` URL in a Dockerfile** (#964, thanks @jay23606) is refused as a URL under `--dockerfile-inputs`, and the message shows it redacted, so a password in it no longer reaches the output.
- **`--fix` with two requirements files that pin the same package** (#951, finishing #872 by @Aadithya-kl) lists and counts it once, and files that need the same change share one line: `In a/requirements.txt and b/requirements.txt, change the pins to …`.

## Docs

- [Goose](https://wheelgap.github.io/wheelgap/mcp/#goose) setup for the MCP server (#947), and a [case study of the OpenAI Python SDK](https://wheelgap.github.io/wheelgap/case-studies/openai-python/) on Python 3.15, where cffi, NumPy and pandas build from source and each has a newer release with the wheel (#949), thanks @kunalkshah1.

## Accuracy

Before this release I ran the referee check (`scripts/check_projects.py`) again, comparing wheelgap's answers with the real installers on 98 inputs from 96 real projects. There were 0 disagreements: against `uv sync` on 129,259 cells (its plan from the lock, not real installs), against pip on 2,802, against `uv pip compile` on 2,846, and against `poetry export` on 5,378. One project whose committed lockfile is out of date can't be compared, and the report lists it. The weekly benchmark also checks the release `uv pip install` picks for a version range in a Dockerfile now (#950, thanks @kunalkshah1).

Full list in the [changelog](https://github.com/wheelgap/wheelgap/blob/main/CHANGELOG.md).

