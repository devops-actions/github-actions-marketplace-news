---
title: Mesh Repair MCP STL Check
date: 2027-01-01 10:07:41 +00:00
tags:
  - alphadl
  - GitHub Actions
draft: false
repo: https://github.com/alphadl/mesh-repair-mcp
marketplace: https://github.com/marketplace/actions/mesh-repair-mcp-stl-check
version: v0.14.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The Mesh Repair MCP action is an AI-driven tool designed to repair 3D mesh files. It offers a local check, repair of copies, and reopening of models to verify saved geometry. Users can supply drawings to catch errors in watertight meshes that might be hidden. The action supports STL format and can handle a variety of complex repairs, including hole filling, simplification, and smoothing. The tool is widely used for ensuring model quality across different applications like synthetic meshes, CAD, and rendering engines.
---


Version updated for **https://github.com/alphadl/mesh-repair-mcp** to version **v0.14.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mesh-repair-mcp-stl-check) to find the latest changes.

## Action Summary

The Mesh Repair MCP action is an AI-driven tool designed to repair 3D mesh files. It offers a local check, repair of copies, and reopening of models to verify saved geometry. Users can supply drawings to catch errors in watertight meshes that might be hidden. The action supports STL format and can handle a variety of complex repairs, including hole filling, simplification, and smoothing. The tool is widely used for ensuring model quality across different applications like synthetic meshes, CAD, and rendering engines.

## What's Changed

- Use `mesh_auto_repair` with `untangle=true` in Auto, Core or Full, or `mesh-repair auto model.glb --untangle`. Install the optional `mesh-repair-mcp[untangle]` extra. Auto checks a closed geometry copy and a separate render copy with the same 0.14 limits. [One-step example](https://github.com/alphadl/mesh-repair-mcp/blob/v0.14.1/docs/auto.md#static-glb-files).
- Read the same Auto verdict in the CLI, MCP response and saved JSON. Only verified ready pairs expose both top-level paths. GLB inspection never moves vertices. Auto refuses CAD constraints on GLB.
- [Replay 100 original GLBs over MCP](https://github.com/alphadl/mesh-repair-mcp/blob/v0.14.1/benchmarks/generated/auto-glb.md). The 56 ready pairs include 20 already-closed inputs, 25 seam reconstructions and 11 local repairs. All 74 files from the original 37-case cohort match the 0.14.0 hashes. [Reproduce the 096 obstruction](https://github.com/alphadl/mesh-repair-mcp/blob/v0.14.1/benchmarks/generated/096.md) for fixed connectivity and the original movement and normal limits.


**Full Changelog**: https://github.com/alphadl/mesh-repair-mcp/compare/v0.14.0...v0.14.1
