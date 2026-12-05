---
title: wheelgap
date: 2026-12-05 06:37:02 +00:00
tags:
  - wheelgap
  - GitHub Actions
draft: false
repo: https://github.com/wheelgap/wheelgap
marketplace: https://github.com/marketplace/actions/wheelgap
version: v0.18.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action helps developers identify and manage packages that need to be built from source when installing them, which can slow down their builds and fail on certain platforms like Alpine or ARM. The action uses a lockfile to determine which packages should build and provides suggestions on how to fix these issues by upgrading to official releases or using unofficial wheels available in the gap wheel index.
---


Version updated for **https://github.com/wheelgap/wheelgap** to version **v0.18.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/wheelgap) to find the latest changes.

## Action Summary

This GitHub Action helps developers identify and manage packages that need to be built from source when installing them, which can slow down their builds and fail on certain platforms like Alpine or ARM. The action uses a lockfile to determine which packages should build and provides suggestions on how to fix these issues by upgrading to official releases or using unofficial wheels available in the gap wheel index.

## What's Changed

0.18.0 makes wheelgap easier for a coding agent to use on its own: hand it a failed install log and it names the dependency that failed and the release with a wheel; point it at a lockfile and it gives each fix as a command the agent can run, or says why there isn't one.

## New

- **`--from-log` with nothing else** (#938, thanks @Beehtrix). Pipe a failed install into wheelgap and it reads the Python from the log itself: uv's interpreter line, a uv-managed Python, uv pip's environment line, or pip's build folders (free-threaded builds too). The platform comes from a macOS or Windows build folder, or else the machine it runs on. It says what it assumed, on stderr and in `--json`'s `from_log_notes`. A log that names no Python (pip often stops before it compiles anything, at "Getting requirements to build wheel") still needs `-p`:

  ```console
  $ pip install -r requirements.txt 2>&1 | uvx wheelgap@0.18.0 --from-log -
  ```

  On Linux a build folder names the kernel's machine, not the Python's (a 32-bit Raspberry Pi userland logs `linux-aarch64`, Alpine logs plain `linux-x86_64`), so there the platform is this machine's and the note tells you to pass `-t` for a container.

- **`fix_commands` in `--fix --json` and the MCP tools** (#932, thanks @AdityaSreevatsaK). Each official upgrade comes as an argv list to run (`command`, its `cwd`, what to run `then`) and an `expect` to check afterwards, or a `reason` and no command where there isn't one exact safe command (a package with no single release for every target, a uv override, a lock not named `uv.lock`, an exclude-newer cutoff, a requirements file, a `--from-log` result). wheelgap never guesses a command; unofficial gap wheels stay in `gap_wheels`, for a person to approve.

- **The commonest "No fix yet" now has a fix** (#914, #942). When another locked package pins the release back (pydantic-core under pydantic is the classic), `--fix` on a uv.lock now says to upgrade both in one command:

  ```console
  pydantic-core 2.33.2 -> 2.50.5: linux-x86_64 (pydantic requires pydantic-core==2.33.2, so upgrade pydantic with it)
  ... run uv lock --upgrade-package pydantic-core --upgrade-package pydantic, then uv sync
  ```

  That's a real lock with pydantic 2.11.7 on Python 3.14, and running the command locks pydantic 2.14.4 and pydantic-core 2.50.5, as named. wheelgap claims it only after picking the releases the way uv would (the newest pydantic, then the pydantic-core its pin lands on, stepping down past one that needs another locked package moved) and checking the landing release is newer, has the wheel, covers your Python and keeps every wheel the locked one had. When it can't be sure uv lands there, it stays "No fix yet" and says why. Every rule was checked against real `uv lock` runs.

- **uv ranges in Dockerfiles** (#907, thanks @GabrielVarao). `--dockerfile-inputs` now checks version ranges and bare names under `uv pip install` by uv's own rule (it ignores a Requires-Python upper bound, and takes pre-releases only when the range names one), instead of refusing them.

- **MCP `check_project`** (#919, thanks @AdityaSreevatsaK): give it a project folder and it finds the input and the platforms the project ships to (from `[tool.wheelgap]`, CI and Dockerfiles) before checking, and gives no verdict when it can't tell.
- **`--lockdown-format env` or `dockerfile`** (#927, thanks @Franky100-pig) prints lockdown's plan as uv environment variables, for a CI job or a Dockerfile.

## Fixed

- **Ranges whose newest release has no file for a platform** (#934, thanks @jay23606). pip falls back to an older release in the range. wheelgap said `missing`; now it says `unknown` when an older release the range allows would install there, and still `missing` when none would.
- **`wheelgap lockdown`** no longer names `--fix`, a flag you didn't pass, in its notes (#933, thanks @omarelshamy25x).

## Docs

- The copy-paste `AGENTS.md` block tells an agent what to do when an install fails building a package: run `--from-log` and prefer the release with a wheel over installing compilers (#935).
- New tracker pages: [Failed building wheel?](https://wheelgap.github.io/tracker/failed-building-wheel/), every top package that builds from source on each platform with its fix, and [Lockdown on popular projects](https://wheelgap.github.io/tracker/lockdown/), what refusing source builds takes for FastAPI, pydantic, crewAI and five more, refreshed nightly.

## Accuracy

Before this release I ran the referee check (`scripts/check_projects.py`) again, comparing wheelgap's answers with the real installers on 98 inputs from 96 real projects. There were 0 disagreements: against `uv sync` on 129,259 cells (its plan from the lock, not real installs), against pip on 2,802, against `uv pip compile` on 2,846, and against `poetry export` on 5,378. One project whose committed lockfile is out of date can't be compared, and the report lists it.

Full list in the [changelog](https://github.com/wheelgap/wheelgap/blob/main/CHANGELOG.md).

