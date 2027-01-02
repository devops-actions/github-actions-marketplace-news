---
title: "Mesh Repair MCP STL Check"
date: 2027-01-01 23:01:45 +00:00
tags:
  - "alphadl"
  - GitHub Actions
draft: false
repo: "https://github.com/alphadl/mesh-repair-mcp"
marketplace: "https://github.com/marketplace/actions/mesh-repair-mcp-stl-check"
version: "v0.14.2"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "Mesh Repair MCP is a GitHub Action designed to repair 3D models, generate copies, and verify the results. It automates the process of checking models for issues, repairing them offline, and verifying the changes with an offline report. The action supports various file formats including STL, OBJ, NPZ, Static GLB, and integrates with ComfyUI workflows for generating textures."
---


Version updated for **https://github.com/alphadl/mesh-repair-mcp** to version **v0.14.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mesh-repair-mcp-stl-check) to find the latest changes.

## Action Summary

Mesh Repair MCP is a GitHub Action designed to repair 3D models, generate copies, and verify the results. It automates the process of checking models for issues, repairing them offline, and verifying the changes with an offline report. The action supports various file formats including STL, OBJ, NPZ, Static GLB, and integrates with ComfyUI workflows for generating textures.

## What's Changed

- Show the requested GLB pair and the original verdict separately on share cards. A verified seam copy can be ready while its source still needs review. Refresh the [standalone skill](https://github.com/alphadl/mesh-repair-mcp/blob/main/docs/share.md) to get the fix and the new explicit `--geometry-copy` option.
- Keep incomplete evidence and review-only outputs out of delivery. Check the installed wheel against ready, failed and review cases before release. Geometry limits are unchanged.
- Explain the next step in English and Chinese in Auto CLI and GLB reports. Preview selected counts and status locally before opening the new [mesh feedback form](https://github.com/alphadl/mesh-repair-mcp/issues/new?template=mesh-report.yml). No automatic submission.
- Try the [two cats](https://liamding.cc/mesh-repair-mcp/generated-glb/), [run a first test](https://github.com/alphadl/mesh-repair-mcp/blob/main/CONTRIBUTING.md) or [pick a contributor task](https://github.com/alphadl/mesh-repair-mcp/contribute).


**Full Changelog**: https://github.com/alphadl/mesh-repair-mcp/compare/v0.14.1...v0.14.2
