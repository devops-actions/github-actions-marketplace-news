---
title: AdversaryGate
date: 2026-12-05 14:27:34 +00:00
tags:
  - Sanflow10
  - GitHub Actions
draft: false
repo: https://github.com/Sanflow10/adversary-gate
marketplace: https://github.com/marketplace/actions/adversarygate
version: v4.0.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  The AdversaryGate is a fail-closed verification gate designed to assess AI-written patches against baseline code and ensure they do not introduce new security vulnerabilities or regress existing ones. It runs tests on both the original and modified code, measures only lines written by the patch, and provides `MERGE`, `BLOCK`, or `INCONCLUSIVE` decisions based on evidence. The tool is focused on providing reliable feedback for AI-generated code changes without relying solely on model intelligence.
---


Version updated for **https://github.com/Sanflow10/adversary-gate** to version **v4.0.0**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/adversarygate) to find the latest changes.

## Action Summary

The AdversaryGate is a fail-closed verification gate designed to assess AI-written patches against baseline code and ensure they do not introduce new security vulnerabilities or regress existing ones. It runs tests on both the original and modified code, measures only lines written by the patch, and provides `MERGE`, `BLOCK`, or `INCONCLUSIVE` decisions based on evidence. The tool is focused on providing reliable feedback for AI-generated code changes without relying solely on model intelligence.

## What's Changed

Security release. Up to 3.0.18 the gate could answer `MERGE` to a patch it had not judged in full. This release closes those cases, each with a test that fails without the fix, and stops several honest patches from getting `INCONCLUSIVE` for no good reason. The [CHANGELOG](https://github.com/Sanflow10/adversary-gate/blob/main/CHANGELOG.md#400--2026-12-05) lists every change.

**Why 4.0.0.** Two defaults changed, and either can stop a setup that worked on 3.0.18:

- `--sandbox` defaults to `bwrap`. Where bubblewrap cannot run, the gate stops with exit 3 and says why. Install bubblewrap (`apt install bubblewrap`), or pass `--sandbox none`. GitHub's hosted Ubuntu runners have it.
- The MCP server needs `ADVERSARY_GATE_BASE_REF` (for example `origin/main`). Unset, `verify_repo` runs nothing.

**On `@v3`?** 3.0.19 follows: the same fixes to the answers, with 3.0.18's defaults. The floating `v3` tag moves there; `v4` follows 4.x.

**More patches go to a person,** each with the reason in the answer: a dependency list, lockfile, build or CI file changed with the code; an old test edited in the same patch as the source; a document changed with a module that runs text. The CHANGELOG says how to keep honest patches merging. In `base-sha` mode the Action now stops with exit 4 when the checkout differs from `HEAD`.

**Still open**, and said in `SECURITY.md`: a document run through a name built at run time is not caught.

Install: `pip install adversary-gate==4.0.0` · MCP: `uvx adversary-gate-mcp` · Action: `uses: Sanflow10/adversary-gate@v4`

