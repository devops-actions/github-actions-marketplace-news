---
title: Mesh Repair MCP STL Check
date: 2026-12-30 18:37:15 +00:00
tags:
  - alphadl
  - GitHub Actions
draft: false
repo: https://github.com/alphadl/mesh-repair-mcp
marketplace: https://github.com/marketplace/actions/mesh-repair-mcp-stl-check
version: v0.11.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Mesh Repair MCP is a tool that automatically repairs 3D models, helping users identify and correct errors such as missing triangles and winding issues. It provides local model verification and repair capabilities by comparing the model against an approved reference solid. The action supports STL files, OBJ objects, and geometry NPZ formats, ensuring accurate repair results while keeping the original model intact.
---


Version updated for **https://github.com/alphadl/mesh-repair-mcp** to version **v0.11.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mesh-repair-mcp-stl-check) to find the latest changes.

## Action Summary

Mesh Repair MCP is a tool that automatically repairs 3D models, helping users identify and correct errors such as missing triangles and winding issues. It provides local model verification and repair capabilities by comparing the model against an approved reference solid. The action supports STL files, OBJ objects, and geometry NPZ formats, ensuring accurate repair results while keeping the original model intact.

## What's Changed

- Verify nominal Z bores when a CAD exporter samples the two rims at different angles or counts. Both fits must certify the same wall triangles and satisfy the same drawing. Keep the 1 ppm radial bound, 10° normal limit, exact exterior check and restriction on pin clearance.
- Report both end spacings for independently sampled rims. The reported spacing and error use the end farthest from the requested distance.
- [Replay the SolidCraft Fine case](https://github.com/alphadl/mesh-repair-mcp/blob/v0.11.1/examples/solidcraft/fine.md) with a 133/132-vertex bore. The new drawing check ran locally. Vidimus handled CAD, copy repair and DFM on a byte-identical export. Its 0.11.0 worker still required review for the bore check during this test.


**Full Changelog**: https://github.com/alphadl/mesh-repair-mcp/compare/v0.11.0...v0.11.1
