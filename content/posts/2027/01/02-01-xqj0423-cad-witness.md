---
title: "CAD Witness STEP verification"
date: 2027-01-02 01:35:11 +00:00
tags:
  - "xqj0423"
  - GitHub Actions
draft: false
repo: "https://github.com/xqj0423/cad-witness"
marketplace: "https://github.com/marketplace/actions/cad-witness-step-verification"
version: "v0.5.1"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "CAD Witness is a tool that verifies local geometry of STEP models against engineering specifications. It checks dimensions, hole positions and diameters, topology, solid validity, completeness, and provides JSON reports with measured evidence and SHA-256 bindings to the inputs. It can detect errors such as radial shifts on holes and missing or incorrect hole diameters, and is limited to checking holes along ±Z axis."
---


Version updated for **https://github.com/xqj0423/cad-witness** to version **v0.5.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cad-witness-step-verification) to find the latest changes.

## Action Summary

CAD Witness is a tool that verifies local geometry of STEP models against engineering specifications. It checks dimensions, hole positions and diameters, topology, solid validity, completeness, and provides JSON reports with measured evidence and SHA-256 bindings to the inputs. It can detect errors such as radial shifts on holes and missing or incorrect hole diameters, and is limited to checking holes along ±Z axis.

## What's Changed

CAD Witness v0.5.1 adds MCP Registry metadata.

- The README includes the PyPI package ownership marker for io.github.xqj0423/cad-witness.
- The root server.json declares the PyPI package, the optional MCP extra, and the cad-witness-mcp stdio entry point.

Verification semantics, report and specification schemas, and MCP tools are unchanged from v0.5.0.

Install with `pip install cad-witness==0.5.1`. For MCP, run `uvx --from "cad-witness[mcp]==0.5.1" cad-witness-mcp`.

