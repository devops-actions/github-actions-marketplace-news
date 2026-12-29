---
title: AgentryPoint agent check
date: 2026-12-29 17:00:47 +00:00
tags:
  - VisionAIx
  - GitHub Actions
draft: false
repo: https://github.com/VisionAIx/agentrypoint
marketplace: https://github.com/marketplace/actions/agentrypoint-agent-check
version: v0.3.4
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  AgentryPoint is an open-source tool designed to test whether AI agents can complete a purchase journey on online stores, providing visibility into where they stop and why through real browser interactions. It automates testing tasks such as adding products to cart and reaching payment pages, helping developers identify issues in their store's functionality.
---


Version updated for **https://github.com/VisionAIx/agentrypoint** to version **v0.3.4**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agentrypoint-agent-check) to find the latest changes.

## Action Summary

AgentryPoint is an open-source tool designed to test whether AI agents can complete a purchase journey on online stores, providing visibility into where they stop and why through real browser interactions. It automates testing tasks such as adding products to cart and reaching payment pages, helping developers identify issues in their store's functionality.

## What's Changed

Two ways to keep an AI agent able to buy from a store, from a build:

```yaml
- uses: VisionAIx/agentrypoint@v0.3.4
  with:
    site: https://your-store.example
    product: /products/blue-t-shirt
```

That step needs no model, no secret and no browser. Add `journey: journey.yaml` and a model's settings to have an agent make the purchase journey in a real browser too. [Use it in CI](https://github.com/VisionAIx/agentrypoint/blob/v0.3.4/docs/ci.md) has every input.

On your own machine: `npx agentrypoint@0.3.4 protocols https://your-store.example`

There is no 0.3.3. A directory that lists the MCP server built a release under that number from
the code of 0.3.2, so the number is left unused: one number stands for one set of code.

### Added

- **`agentrypoint protocols <site>` reads, without a browser, what a store offers an AI assistant.**
  An assistant does not always open a store in a browser: it may fetch a page as text, read the
  product's data, or ask the store through a commerce protocol. The new command reads what a store
  serves for those with plain web requests, each sent under this tool's own name. It needs no
  model and no Chromium. It reads `robots.txt` for each AI agent by name, the product's structured
  data, the product data that Shopify and WooCommerce publish, the store's profile for the
  Universal Commerce Protocol and, when you give the address of a profile of your own, its
  catalogue. It says where two of those give a different price, currency or stock level for one
  offer. Each row says `ok`, `problem`, `not offered`, `not known` or `not checked`, and there is
  no score. `--json` prints the result for a program, `--out` writes it to a folder as JSON and as
  Markdown for a job's page, where an address is given as far as its path, and `--demo` checks the
  demo store, with `--fault interface-mismatch` for a shop whose interfaces disagree on purpose.
  The command exits with 1 when a row is a problem. It is in the command line only, and is not one of
  the MCP server's tools.
- **The repository is a GitHub Action.** One step of a workflow, `uses: VisionAIx/agentrypoint`
  at a release's tag, installs the command, runs a journey in a browser, reads without a browser
  what a store offers AI assistants, writes both results to the job's page, keeps the report folder
  as an artifact and fails unless every check passed. With `site` alone it needs no model and no
  secret. No input is written into a script, and while a check prints, the build system's own
  commands are stopped, so a line a tested page wrote cannot be read as one. `docs/ci.md` has every
  input and output, and the same checks for GitLab CI and other build systems.
- **`run` writes its result for a build system as well.** Beside `report.html` and `summary.json`
  there are now `summary.md`, the result in short as Markdown, and `junit.xml`, in which each agent
  is a suite and each run is a test. A failed run is a failure filed under its cause, with where it
  stopped, why, and the fix. A run that could not be completed is an error, because it is not a
  result about the site. An address in either file is cut to its site and path, so nothing that
  follows a `?` or sits before an `@` is carried into a page a build system shows.

### Changed

- **Every MCP tool gives all four hints.** Eight of the eleven left out whether a call changes
  anything that is there, or whether a second call does more than the first, and a client reads a
  hint that is left out as the worse of the two. What the tools do has not changed.

