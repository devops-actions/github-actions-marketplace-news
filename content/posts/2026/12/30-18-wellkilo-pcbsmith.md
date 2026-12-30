---
title: pcbsmith build
date: 2026-12-30 18:25:41 +00:00
tags:
  - wellkilo
  - GitHub Actions
draft: false
repo: https://github.com/wellkilo/pcbsmith
marketplace: https://github.com/marketplace/actions/pcbsmith-build
version: v0.6.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The pcbsmith action converts AI-generated schematic designs into fully functional PCB layouts using KiCad. It automates placement, autorouting, DRC checks, and generates Gerbers, BOMs, and CPL files. The action ensures a clean board by identifying and fixing errors in ERC checks. It supports multi-layer boards with customizable shapes and cutouts, including USB pairs for differential routing.
---


Version updated for **https://github.com/wellkilo/pcbsmith** to version **v0.6.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pcbsmith-build) to find the latest changes.

## Action Summary

The pcbsmith action converts AI-generated schematic designs into fully functional PCB layouts using KiCad. It automates placement, autorouting, DRC checks, and generates Gerbers, BOMs, and CPL files. The action ensures a clean board by identifying and fixing errors in ERC checks. It supports multi-layer boards with customizable shapes and cutouts, including USB pairs for differential routing.

## What's Changed

**Highlights**
- **`pcbsmith fab`**: fixed the board in KiCad after the review? The fab files, DRC/ERC and the review come from
  the board as edited -- nothing is placed or routed again -- with a list of what was changed in KiCad (and a warning
  when a new value still orders the old LCSC part). An unchanged board keeps its sign-off.
- **Copper for the current**: `currents: {VM: 2.4}` sizes the tracks (IPC-2221) and puts vias side by side where the
  net changes layer; the review checks every power path's width and vias.
- **Space for the voltage**: nets above 30 V (`VIN_48V`, `voltages: {HV: 48}`) keep the IPC-2221B clearance,
  checked by KiCad's DRC.

### Production
- **`currents:`** -- `currents: {VM: 2.4, MOTA1: 1.2}` sizes those nets' tracks for the current (IPC-2221, +10 °C,
  1 oz outer copper: 1 A → 0.35 mm, 3 A → 1.4 mm; above 3 mm it says to pour or order 2 oz), keeps them on the outer
  layers of 4/6-layer boards and lets them narrow only right at fine-pitch pads (Freerouting necks down there; the
  browser router too). KiCad gets a net class per width, so its router keeps it when the board is edited. The review
  checks each path against its current: the width it runs at (necks at the pads reported apart) and its vias -- one
  0.3 mm via carries ~0.9 A, and it says how many to put side by side. The motor-driver example declares its currents.
- **Parallel vias**: where a net with a declared current changes layer through a via that cannot carry it, more vias
  go right beside it, joined on both layers by full-width links -- only where every clearance holds, off pads and
  keep-outs (the motor driver: 6 added, VM now changes layer through 3 vias); a place without room is reported and
  flagged by the review, which counts vias side by side as one layer change.
- **High-voltage clearance**: nets above 30 V -- from the name (`VIN_48V`, `+48V`) or `voltages: {HV: 48}` -- keep the
  IPC-2221B clearance for bare outer conductors around their copper (31-150 V 0.6 mm, up to 300 V 1.25 mm, 500 V
  2.5 mm): in the router, and in KiCad's DRC through custom rules (a part's own pads keep its package spacing). The
  review lists them; the scope check still asks for an engineer above 60 V.
- Supply nets named with a voltage suffix (`VIN_48V`, `VBAT_12V`) and motor supplies (`VM`, `VMOT`) are power nets.
- **`pcbsmith fab BUILD_DIR`**: after the review, boards are often fixed in KiCad (a part nudged, a track widened,
  a value changed). Building the spec again would place and route from scratch and lose that, so `fab` takes the
  KiCad board and schematic as they are and does the rest: ERC, DRC (zones refilled in memory, the file is not
  touched), Gerbers and drill, the BOM and placement file from the footprints on the board (values, LCSC numbers,
  positions; the same JLCPCB rotation rules -- byte-identical to the build's for an unedited board), assembly
  drawings, renders, the STEP model and the review. The checklist gets an item with what was changed in KiCad --
  parts moved, turned, flipped, added or deleted, values and LCSC numbers, connections, the outline, the routing --
  and warns when a value changed but the LCSC number still orders the old part. Unchanged boards keep their
  fingerprint and sign-off. Also an MCP tool (`pcbsmith_fab`). `pcbsmith build` records the spec's path so `fab`
  finds it again; KiCad 9 and 10 boards are read.

---

`pip install -U pcbsmith==0.6.0` · Docker: `ghcr.io/wellkilo/pcbsmith:0.6.0` · GitHub Action: `uses: wellkilo/pcbsmith@v0.6.0` · Claude Code: `/plugin install pcbsmith --marketplace wellkilo/pcbsmith` · [try it in your browser](https://wellkilo.github.io/pcbsmith/playground/)

**Full changelog**: https://github.com/wellkilo/pcbsmith/compare/v0.5.0...v0.6.0

