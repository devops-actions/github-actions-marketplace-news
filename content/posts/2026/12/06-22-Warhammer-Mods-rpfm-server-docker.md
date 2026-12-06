---
title: RPFM Server Docker
date: 2026-12-06 22:28:25 +00:00
tags:
  - Warhammer-Mods
  - GitHub Actions
draft: false
repo: https://github.com/Warhammer-Mods/rpfm-server-docker
marketplace: https://github.com/marketplace/actions/rpfm-server-docker
version: v5.3.4-server.1
dependentsNumber: "3"
actionType: Composite
actionSummary: |
  The RPFM Server in Docker GitHub Action automates the deployment and execution of the RPFM backend in a headless environment using GitHub Actions. It allows users to run the server with MCP and WebSocket access, downloads verified images from GitHub Container Registry (GHCR), and provides options for compiling source code or specifying a custom image. The action also supports Docker Compose for local development and builds, ensuring compatibility with RPFM 5.3 and providing detailed documentation on usage, migration, and compliance.
---


Version updated for **https://github.com/Warhammer-Mods/rpfm-server-docker** to version **v5.3.4-server.1**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rpfm-server-docker) to find the latest changes.

## Action Summary

The RPFM Server in Docker GitHub Action automates the deployment and execution of the RPFM backend in a headless environment using GitHub Actions. It allows users to run the server with MCP and WebSocket access, downloads verified images from GitHub Container Registry (GHCR), and provides options for compiling source code or specifying a custom image. The action also supports Docker Compose for local development and builds, ensuring compatibility with RPFM 5.3 and providing detailed documentation on usage, migration, and compliance.

## What's Changed

## What's changed

- Updated RPFM Server to 5.3.4 with matching upstream schemas.
- Improved generated startpos fidelity, added victory objective support and fixed nested-table crashes and duplicate-pack file lookup errors upstream.
- Updated Docker, Compose, manifest and action examples.
- Candidate build, MCP, WH3 schemas and pack disk roundtrip passed.

## Usage

```yaml
- uses: Warhammer-Mods/rpfm-server-docker@v5.3.4-server.1
  id: rpfm
```

Requires Linux x86-64 with Docker. Public image downloads use the verified digest. Remove the container in an always() cleanup step.

- [Upstream release](https://github.com/Frodo45127/rpfm/releases/tag/v5.3.4)
- [Update PR #63](https://github.com/Warhammer-Mods/rpfm-server-docker/pull/63)
- [CI validation](https://github.com/Warhammer-Mods/rpfm-server-docker/actions/runs/47662851247)

**Full changelog:** https://github.com/Warhammer-Mods/rpfm-server-docker/compare/v5.3.3-server.2...v5.3.4-server.1
