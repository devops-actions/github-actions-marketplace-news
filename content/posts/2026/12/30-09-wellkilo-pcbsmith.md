---
title: pcbsmith build
date: 2026-12-30 09:28:46 +00:00
tags:
  - wellkilo
  - GitHub Actions
draft: false
repo: https://github.com/wellkilo/pcbsmith
marketplace: https://github.com/marketplace/actions/pcbsmith-build
version: v0.5.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  pcbsmith is an open-source tool that automates the process of converting YAML specifications into PCB designs using AI agents. It performs tasks such as placement, autorouting, DRC and ERC checking, generating Gerbers, BOMs, CPLs, and PDFs. The action helps streamline the design process by providing a checklist, making design reviews more informative, and facilitating real parts and flexible board layouts.
---


Version updated for **https://github.com/wellkilo/pcbsmith** to version **v0.5.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pcbsmith-build) to find the latest changes.

## Action Summary

pcbsmith is an open-source tool that automates the process of converting YAML specifications into PCB designs using AI agents. It performs tasks such as placement, autorouting, DRC and ERC checking, generating Gerbers, BOMs, CPLs, and PDFs. The action helps streamline the design process by providing a checklist, making design reviews more informative, and facilitating real parts and flexible board layouts.

## What's Changed

**Highlights**
- **From draft to production**: every board comes with a review checklist made for it -- power tree, pull
  resistors, reset/boot, decoupling distances, current capacity, crystal and antenna, polarity, mechanical fit,
  imported footprints, SMT-preview rotations -- a scope check that says when a board needs an engineer (mains,
  switching power, high-speed, precision analog, RF), a bring-up plan for the first boards, a STEP model, and
  `pcbsmith signoff`: a sign-off tied to the exact board.
- **Locked builds**: `pcbsmith: "0.5"` in a spec, and a GitHub Action that really runs the version you pin (or an
  image digest), keeps the outputs as an artifact and can require the sign-off.
- **Playground, reworked**: a highlighted editor, a zoomable board with pin-1 / polarity marks, and Review, BOM
  and Notes tabs.

### Production
- **Production review** (`<name>-review.html` / `-review.md`): every build writes a checklist made for that
  board, for the engineer who signs it off -- pcbsmith's output is a draft that passed DRC/ERC, not a reviewed
  design. It lists what pcbsmith found and measured: the power tree (source → regulator → rail, with each
  rail's loads and capacitors, internal regulators included), every pull-up/pull-down with its value (a USB-C
  CC resistor that is not 5.1k is flagged), the reset/enable/boot circuits and their buttons, the distance
  from every power pin to its nearest capacitor, the current the power tracks and vias carry (IPC-2221), the
  crystal and antenna areas (copper in the keep-out, other signals under the crystal), every polarised part
  (pin 1, cathodes, +), the mechanical fit (holes, connector positions and overhang), pin maps of parts that
  did not come from pcbsmith's checked library, LCSC-imported footprints, the parts to compare in the fab's
  SMT preview, the parts to fit by hand, and "order 5, assemble 2" first. The HTML page shows the polarity
  map and the renders beside the checklist and keeps ticks in the browser.
- **Scope check**: each build says whether the board is the kind pcbsmith is made for (MCU carriers, sensor,
  adapter, LED and keyboard boards, test jigs) or has something an engineer must lay out: mains or other
  voltages above 60 V (30-60 V: clearance), switching regulators (above 2 A: out of scope), high-current
  stages, high-speed buses (DDR, PCIe, MIPI, HDMI, USB 3, Ethernet), precision analog front ends, chip-down RF,
  relays and isolation barriers.
- **Sign-off**: `pcbsmith signoff build/<name> --by "Name"` accepts a board only when every item is ticked
  and the board is still the one that was reviewed: a fingerprint of the KiCad board and schematic (without
  UUIDs and zone fills) that stays the same when an unchanged spec is rebuilt and changes when anything moves.
  It writes `<name>-signoff.json` with the hashes of the files to order; `--verify` is a CI gate. A rebuild of
  an unchanged board keeps the ticks and the sign-off; a changed board starts a fresh checklist.
- **Bring-up plan** (`<name>-bringup.md`) for the first boards: what to look at, the rail-to-GND resistance
  checks, a current-limited first power-up through the right connector, the rail voltages and where to probe
  them, how to program the board (USB, USB-UART, SWD, JTAG, boot buttons) and what to try first.
- **STEP model** of the assembled board (`<name>.step`) for the enclosure. pcbsmith's stand-in models (USB-C,
  tactile and MX switches, EC11) now come with box STEP files, so they are in it too.
- **Polarity map** (`<name>-polarity.svg`): pin 1, cathodes and + marked on the placement.
- The README has a "From draft to production" section (also in Chinese); the Claude Code skill, the MCP build
  tool and llms.txt tell agents to pass the scope and the checklist on to the user and never to sign off for them.

### Locked builds
- **Version pin in the spec**: `pcbsmith: "0.5"` (any 0.5.x) or `"0.5.1"` (exactly) -- the version the board was
  reviewed with. Another version refuses to build it and says how to get the right one: placement and routing
  can change between versions, and a reviewed board should not.
- **GitHub Action** pinned for real: `uses: wellkilo/pcbsmith@v0.5.0` now runs the 0.5.0 image (it ran `latest`
  before). `version:` takes a version, `latest` or an image digest (`sha256:...`, the whole toolchain bit for bit);
  the outputs are kept as a workflow artifact (`pcbsmith-<name>`), the report goes to the job summary, and
  `require-signoff: true` fails the job unless the board just built is the one that was signed off.
- The build record (`report.json` → `tool`) names the toolchain: pcbsmith, kicad-cli and the KiCad image digest,
  Freerouting's version and a hash of its executable, and a hash of the spec's content.

### Web
- **Playground, reworked**: the editor highlights the spec and numbers its lines; the board sits beside it and stays
  in view, with zoom (wheel or buttons), panning, a read-out of the pad or part under the pointer, and switches for
  pin 1 / polarity marks and the ratsnest. New tabs: **Review** (the same production checklist the CLI writes, with
  the scope check and the bring-up plan), **BOM** (lines, quantities, LCSC links, basic/extended, parts to fit by
  hand) and **Notes**. "Describe it" takes half the room (the no-key flow and the key-safety notes fold away).

---

`pip install -U pcbsmith==0.5.0` · Docker: `ghcr.io/wellkilo/pcbsmith:0.5.0` · GitHub Action: `uses: wellkilo/pcbsmith@v0.5.0` · Claude Code: `/plugin install pcbsmith --marketplace wellkilo/pcbsmith` · [try it in your browser](https://wellkilo.github.io/pcbsmith/playground/)

**Full changelog**: https://github.com/wellkilo/pcbsmith/compare/v0.4.0...v0.5.0

