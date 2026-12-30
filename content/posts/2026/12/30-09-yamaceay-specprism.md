---
title: specprism check
date: 2026-12-30 09:17:44 +00:00
tags:
  - yamaceay
  - GitHub Actions
draft: false
repo: https://github.com/yamaceay/specprism
marketplace: https://github.com/marketplace/actions/specprism-check
version: v0.14.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  specprism is a GitHub Action that compares your API specs and code into a single tree, identifies breaking changes, explains them, and fails CI only on unexplained breaking changes. It also checks for spec ↔️ code drifts and provides structural, not textual, change reporting using selectors and annotated "know-how" documentation.
---


Version updated for **https://github.com/yamaceay/specprism** to version **v0.14.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/specprism-check) to find the latest changes.

## Action Summary

specprism is a GitHub Action that compares your API specs and code into a single tree, identifies breaking changes, explains them, and fails CI only on unexplained breaking changes. It also checks for spec ↔️ code drifts and provides structural, not textual, change reporting using selectors and annotated "know-how" documentation.

## What's Changed

Release pull request: #92

Install: `uv tool install specprism==0.14.0` ([PyPI](https://pypi.org/project/specprism/0.14.0/))

### Added

- A repository with one spec at its root (`openapi.yaml`, `openapi.yml`,
  `openapi.json`, `swagger.yaml`, `swagger.yml` or `swagger.json`) needs no
  `specprism.yaml`:
  `check --base origin/main` reads it as `api`, and `knowhow/` as know-how
  if it exists, and says so. With two such files it asks for a project file.
- `specprism init --export CMD --output FILE` sets up any framework that
  writes its OpenAPI or Swagger 2.0 document with a command (Spring with
  springdoc, ASP.NET Core, NestJS, Django, Litestar, Go's swag, Rust's
  utoipa, TypeSpec): a project that reads FILE and, with `--spec`, the same
  drift checks as `--fastapi`. The command is not stored in
  `specprism.yaml`; `check --export CMD` runs it. The new page
  [Any framework](docs/frameworks.md) has the export command for each.

### Fixed

- A missing file says `no such file: PATH`, and a directory given for a file
  says `is a directory, not a file: PATH`, instead of Python's
  `[Errno 2] No such file or directory: '/absolute/path'`. The path is
  relative to the working directory when it is inside it.

Upgrading: nothing changes for projects with a `specprism.yaml`. Without
one, a command that needs a project now reads a single `openapi.*` or
`swagger.*` file at the root instead of stopping with an error (ADR 0010).


