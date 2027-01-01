---
title: Neuroplex Impact
date: 2027-01-01 19:02:37 +00:00
tags:
  - MurilloY
  - GitHub Actions
draft: false
repo: https://github.com/MurilloY/Neuroplex
marketplace: https://github.com/marketplace/actions/neuroplex-impact
version: v0.12.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Neuroplex is an AI-enhancing tool that turns any codebase into a living knowledge graph, allowing AI assistants to query the project structure and dependencies directly through an MCP server. This eliminates the need to re-read files or guess at architecture, leading to more efficient collaboration and reduced token consumption.
---


Version updated for **https://github.com/MurilloY/Neuroplex** to version **v0.12.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/neuroplex-impact) to find the latest changes.

## Action Summary

Neuroplex is an AI-enhancing tool that turns any codebase into a living knowledge graph, allowing AI assistants to query the project structure and dependencies directly through an MCP server. This eliminates the need to re-read files or guess at architecture, leading to more efficient collaboration and reduced token consumption.

## What's Changed

**See what a pull request can affect**, before you merge it. No AI, no keys, and no brain needed. [Guide](https://docs.neuroplex.dev/guides/pull-requests/)

- **GitHub Action:** comments on every pull request which endpoints, code and tests the change can affect, and what was removed but is still used. Add `uses: MurilloY/Neuroplex@v0.12.0` to a workflow.
- **`neuroplex diff`:** the same report in the terminal, before you commit.
- **FastAPI dependencies:** `Depends(f)` and `Security(f)` now link the function or route to `f`, including through aliases such as `SessionDep = Annotated[Session, Depends(get_db)]`. Before, `impact get_db` could answer that nothing depends on it.

Brains from earlier versions keep working. Run `neuroplex update` to add the FastAPI links.

Upgrade with `npm install -g neuroplex@latest`. Full changelog: https://docs.neuroplex.dev/project/changelog/

