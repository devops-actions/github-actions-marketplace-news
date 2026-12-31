---
title: Mesh Repair MCP STL Check
date: 2026-12-31 09:34:52 +00:00
tags:
  - alphadl
  - GitHub Actions
draft: false
repo: https://github.com/alphadl/mesh-repair-mcp
marketplace: https://github.com/marketplace/actions/mesh-repair-mcp-stl-check
version: v0.12.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Mesh Repair MCP is a tool for automatically repairing 3D models, focusing on cleaning up duplicate or degenerate faces, correcting winding issues, and ensuring open edges are retained. It automates tasks such as checking model integrity, generating reports, and providing visual feedback through interactive comparisons. The tool supports various input formats including STL, OBJ, and geometry NPZ files.
---


Version updated for **https://github.com/alphadl/mesh-repair-mcp** to version **v0.12.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mesh-repair-mcp-stl-check) to find the latest changes.

## Action Summary

Mesh Repair MCP is a tool for automatically repairing 3D models, focusing on cleaning up duplicate or degenerate faces, correcting winding issues, and ensuring open edges are retained. It automates tasks such as checking model integrity, generating reports, and providing visual feedback through interactive comparisons. The tool supports various input formats including STL, OBJ, and geometry NPZ files.

## What's Changed

- Inspect non-manifold vertices in both the indexed and exact-position GLB views. The JSON and bilingual HTML reports show which locations changed, including when the total fell. An incomplete check returns a null count. [Issue #20](https://github.com/alphadl/mesh-repair-mcp/issues/20)
- Withhold GLB review copies that introduce a vertex defect in either view. Compare all IDs on readback, retain the existing strict checks and keep position grouping read-only. [Guide](https://github.com/alphadl/mesh-repair-mcp/blob/v0.12.0/docs/glb.md#track-local-changes)
- Recount [vertex links on the original 100 GLBs](https://github.com/alphadl/mesh-repair-mcp/blob/v0.12.0/docs/100-models.md#vertex-links). Of 28 files with newly affected locations, nine had fewer non-manifold vertices after grouping.


**Full Changelog**: https://github.com/alphadl/mesh-repair-mcp/compare/v0.11.1...v0.12.0
