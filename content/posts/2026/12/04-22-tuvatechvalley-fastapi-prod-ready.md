---
title: FastAPI Prod Ready Audit
date: 2026-12-04 22:35:03 +00:00
tags:
  - tuvatechvalley
  - GitHub Actions
draft: false
repo: https://github.com/tuvatechvalley/fastapi-prod-ready
marketplace: https://github.com/marketplace/actions/fastapi-prod-ready-audit
version: v0.3.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The GitHub Action `fastapi-prod-ready` is an open-source agent skill bundle that audits and hardens FastAPI + PostgreSQL backends to improve production readiness. It focuses on identifying concurrency issues, PostgreSQL database discipline, zero-downtime migrations, API security, and operational hardening. The action uses the Python AST to detect blocking sync calls, race conditions, and other production bugs related to high-traffic environments.
---


Version updated for **https://github.com/tuvatechvalley/fastapi-prod-ready** to version **v0.3.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/fastapi-prod-ready-audit) to find the latest changes.

## Action Summary

The GitHub Action `fastapi-prod-ready` is an open-source agent skill bundle that audits and hardens FastAPI + PostgreSQL backends to improve production readiness. It focuses on identifying concurrency issues, PostgreSQL database discipline, zero-downtime migrations, API security, and operational hardening. The action uses the Python AST to detect blocking sync calls, race conditions, and other production bugs related to high-traffic environments.

## What's Changed

## What's New in v0.3.1

### Added
- **Async lazy relationship access check (`async-lazy-relationship-access`):** detects `async def` queries (`select(Model)`, `db.get(Model, ...)`, `db.scalars(...)`) that access non-eager SQLAlchemy `relationship()` attributes without `selectinload`/`joinedload`/`subqueryload`/`immediateload`/`contains_eager` (or `awaitable_attrs` / `db.refresh(..., [...])`), preventing runtime `MissingGreenlet` and `lazy="raise"` crashes.
- **Regression & decoy tests (`prod_edge_cases`):** 134 total checks verifying recall and zero false positives across async relationship loading, CORS middleware variants, and PostgreSQL `statement_timeout` configurations.

### Improved
- **CORS wildcard + credentials detection (`unsafe-cors-wildcard`):** now also catches `Middleware(CORSMiddleware, ...)`, direct `CORSMiddleware(app, ...)` ASGI wrapping, `**kwargs` unpacking, and `os.getenv(..., "*").split(",")` fallbacks while ignoring safe filter comprehensions (`if o != "*"`).
- **PostgreSQL `statement_timeout` detection (`async-engine-pool-config`):** flags explicitly disabled timeouts (`"0"`, `0`, `None`, `"0ms"`, `"0s"`), resolves nested `server_settings` variables inside `connect_args`, and recognizes `SET statement_timeout` in SQLAlchemy `@event.listens_for(..., "connect")` listeners and DSN URLs.

