---
title: "mcp-doctor"
date: 2027-01-02 02:12:28 +00:00
tags:
  - "vishalhabib99"
  - GitHub Actions
draft: false
repo: "https://github.com/vishalhabib99/mcp-doctor"
marketplace: "https://github.com/marketplace/actions/mcp-doctor"
version: "v1.52.0"
dependentsNumber: "1"
actionType: "Composite"
actionSummary: "mcp-doctor is an AI tools evaluation and guardrails action that helps maintainers identify and fix bugs in their Python command-line tools. It supports evaluating and repairing servers and tools, provides error messages for common issues, and can automatically repair failing installations. This tool ensures that AI agents are protected from crashes on fresh installs and helps developers quickly resolve integration problems."
---


Version updated for **https://github.com/vishalhabib99/mcp-doctor** to version **v1.52.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mcp-doctor) to find the latest changes.

## Action Summary

mcp-doctor is an AI tools evaluation and guardrails action that helps maintainers identify and fix bugs in their Python command-line tools. It supports evaluating and repairing servers and tools, provides error messages for common issues, and can automatically repair failing installations. This tool ensures that AI agents are protected from crashes on fresh installs and helps developers quickly resolve integration problems.

## What's Changed

**`mcp-doctor --fix` now fills in missing parameters in NumPy docstrings**, in the same style, with the type from the signature, before the next section. Thanks to @AnkitPandit120 (#92).

```bash
uvx mcp-server-lint@latest . --fix
```

It adds `TODO` placeholders for you to fill in. Google-style `Args:` and Sphinx `:param:` docstrings already worked this way.

It leaves a docstring alone when:

- it mixes styles or has more than one parameter section
- a missing name is already mentioned in a form it can't read, such as `` `days` `` or `days / hours`
- the closing quotes share a line with text

No check or grade changed.

PyPI: `mcp-server-lint` 0.52.0

