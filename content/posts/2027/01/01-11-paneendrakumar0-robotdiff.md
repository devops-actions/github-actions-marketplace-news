---
title: RobotDiff — 3D & Physical PR Diff
date: 2027-01-01 11:09:53 +00:00
tags:
  - paneendrakumar0
  - GitHub Actions
draft: false
repo: https://github.com/paneendrakumar0/robotdiff
marketplace: https://github.com/marketplace/actions/robotdiff-3d-physical-pr-diff
version: v1.5.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  RobotDiff automates the analysis of changes in robot configurations across different formats (URDF, Xacro, MJCF, SDF, and OpenUSD). It provides structural, kinematic, inertial, and self-collision diffs without requiring a ROS runtime, helping detect subtle changes that could impact physical properties or operational capabilities. The tool outputs actionable CI gates and 3D overlays to visualize potential issues.
---


Version updated for **https://github.com/paneendrakumar0/robotdiff** to version **v1.5.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/robotdiff-3d-physical-pr-diff) to find the latest changes.

## Action Summary

RobotDiff automates the analysis of changes in robot configurations across different formats (URDF, Xacro, MJCF, SDF, and OpenUSD). It provides structural, kinematic, inertial, and self-collision diffs without requiring a ROS runtime, helping detect subtle changes that could impact physical properties or operational capabilities. The tool outputs actionable CI gates and 3D overlays to visualize potential issues.

## What's Changed

## Highlights

- **Curated Offline Model Zoo (`robotdiff models`, `robotdiff.zoo`):**
  - Indexes **500 distinct physical robots** and **645 pinned descriptions** (URDF, Xacro, MJCF, SDF, OpenUSD) validated against Draft 2020-12 JSON Schema, bundling **zero** third-party meshes or CAD assets in wheels or source distributions.
  - Adds `robotdiff models list|search|info|fetch|cache|validate`, `zoo:<id>@<format>` direct resolution in `robotdiff diff`, `--offline` mode, and cross-format correspondence (`compare_cached_representations`).
- **Hardened Security & GitHub Action Fork Boundaries (`ModelCache`, `_xml_utils.py`, `ci.py`):**
  - Enforces HTTPS-only remotes, 40-char SHA-1 Git pinning, SHA-256 verification, two-phase `git ls-tree` preflight (`250 MiB` cap), streamed `.tar.gz`/`.zip` byte limits, POSIX `RLIMIT_FSIZE`, whole-root LRU eviction accounting for `index.json`/staging overhead, compact Windows-safe cache slugs, and fail-closed `strict_storage_limit`.
  - Fork-hardened GitHub Actions (`use_xacro_cli` disabled on fork PRs, orphan branch/write skipping, read-only `GITHUB_TOKEN`, path/command sanitization), verified live end-to-end on same-repo PR #2 and cross-account external fork PR #8 (`52784924246` positive + `52785969972` fail-closed negative).
- **Asset-Level Licensing Governance (`validation/ZOO_LICENSE_REVIEW.md`):**
  - Audited all `85` flagged physical robots (`100` representations) across descriptions, visual/collision meshes, textures, and OEM terms; **`41` restricted/uncertain models** are blocked from automatic retrieval by default (`--accept-restricted-license` opt-in), leaving **`459` redistribution-clear models**.
- **Parser & Kinematics Improvements:**
  - MJCF mesh/capsule/joint-pivot inertia (`float32` vertex fidelity matching MuJoCo `4.2.0`), Xacro AST `insert_block` forwarding and slicing/boolean coercion, file-backed `trimesh` LRU caching backed by `load_bounded_mesh`, OpenUSD `child_origin_xyz`/`rpy` & closed-loop detection, and graceful placeholder fallback when optional `.dae` codecs (`pycollada`) are omitted (`robotdiff[collada]`).
- **Verified Numerical & Full-Corpus Coverage (`validation/REPORT.md`, `validation/COMPATIBILITY.md`):**
  - **Independent reference verification:** `124` evaluated physical robots (`100` poses each, `seed=20261228`) across MuJoCo `4.2.0`, Pinocchio `4.1.0`, and Coal `3.0.3`, with **`111` passing all applicable metrics** (`57` moving floating-base $SE(3)$, `109` Coal clearance + collision).
  - **Bounded full-corpus evaluation (`2971c42`):** Across all `645` representations (`500` unique physical robots), **`312` passed** and **`209` partially supported** (`226` fully passed + `179` partially supported = `405 / 500` operational physical robots; `49` unsupported, `15` upstream_invalid, `60` unresolved, `0` unexpected crashes). Cross-format evaluation (`594a154`) verified **`116` multi-format pairs** with `0` errors.

## Installation

```bash
# Core CLI, headless renderer, Interactive HTML viewer, MCP server, & offline Model Zoo index
pip install robotdiff

# With optional COLLADA (.dae) visual mesh decoding
pip install "robotdiff[collada]"

# Or install / run with uv
uv tool install robotdiff
```

For binary `.usd`/`.usdc` stages beyond ASCII `.usda`, install `usd-core` separately.

## Verification & Checksums

- Cross-platform GitHub Actions CI (`ubuntu-latest` Python `3.10`–`3.13`, `windows-latest` `3.12`, `macos-15-intel` `3.12`), Ruff lint, `183` pytest tests, Twine verification, and clean wheel/sdist installs verified on commit `a8b676c57aa0b41c5a3f733d0fa1dffbab99bea5`.
- **SHA-256 Checksums:**
  - `robotdiff-1.5.0-py3-none-any.whl`: `2d8ffa7969132296e711ee688934b310e405af6b8b40ee783bc9ef68e1a3bc2b`
  - `robotdiff-1.5.0.tar.gz`: `53371b7a407b4852bcba4c0b45039f00722cf0ba6765715f3810570a8c82cf4f`

## Known Limitations

- Compatibility is partial rather than universal across all 500 cataloged robots (`validation/COMPATIBILITY.md`): MJCF closed-loop `<equality>` constraints (`29`), zero-link Xacro helper macros (`14`), SDF `screw` joints (`3` PR2), multi-model SDF worlds (`3`), external multi-repo ROS packages (`~13`), oversized `>250 MiB` / timeout monoliths (`doosan`, `rubicon`, `elephantrobotics`), and arbitrary binary `.usd`/`.usdc` simulation graphs remain outside full scope.


