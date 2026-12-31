---
title: pcbsmith build
date: 2026-12-31 17:38:06 +00:00
tags:
  - wellkilo
  - GitHub Actions
draft: false
repo: https://github.com/wellkilo/pcbsmith
marketplace: https://github.com/marketplace/actions/pcbsmith-build
version: v0.7.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  pcbsmith is an open-source tool that converts a YAML specification into a complete, DRC-clean PCB design using machine learning. It handles placement, routing, and various PCB configurations efficiently. The action automates the entire process from generating a schematic to producing high-quality Gerbers, BOMs, and 3D models for production. This enables faster and more reliable PCB designs through AI-driven automation.
---


Version updated for **https://github.com/wellkilo/pcbsmith** to version **v0.7.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pcbsmith-build) to find the latest changes.

## Action Summary

pcbsmith is an open-source tool that converts a YAML specification into a complete, DRC-clean PCB design using machine learning. It handles placement, routing, and various PCB configurations efficiently. The action automates the entire process from generating a schematic to producing high-quality Gerbers, BOMs, and 3D models for production. This enables faster and more reliable PCB designs through AI-driven automation.

## What's Changed


**Highlights**
- **`pcbsmith case`**: a 3D-printable enclosure for any built board, measured from the parts' real 3D models -- and
  on the website, ten example boards sit in theirs.
- **`pcbsmith preflight`**: the last look before ordering -- signed off and unchanged, DRC/ERC, fab files, parts in
  stock with packages that match the footprints, version pinned.
- **Production test**: `test_points:` adds pads for probes and `pcbsmith jig` writes the pogo-pin fixture's spec.
- **A deeper review**: protection at the connectors, LED currents, LDO heat, crystal load capacitors, I2C addresses
  and how the firmware gets in, on top of the 0.5 checklist; `pcbsmith check --review` shows it in a second.
- **Parts and revisions**: in-stock stand-ins for parts that are short, the part number's package against the
  footprint, the cost of two-sided assembly, and `pcbsmith diff` between two revisions of a board.

### Production
- **`pcbsmith case BUILD_DIR`: a case to print.** Every part is measured from its real KiCad 3D model (the board's
  GLB export, one node per reference) and the board gets a parametric OpenSCAD enclosure: openings in the wall for
  connectors at the edge (and anything that overhangs it), closed above them by tabs on the lid; screw standoffs at
  the mounting holes, or support posts where nothing is under the board; a lid that drops into a rebate at the top of
  the walls, with holes over push buttons, light holes over LEDs, slots over vertical pin headers and posts that hold
  the board down. Heights follow the tallest part above and the deepest below; wall, gap, clearance and every hole
  are variables at the top of the file. `--stl` exports base and lid with OpenSCAD (local or its Docker image); MCP
  tool `pcbsmith_case`; `pcbsmith build --case` writes it with every build.
- **`pcbsmith preflight BUILD_DIR`**: the last look before clicking "order", as go / check / stop -- signed off and
  the board unchanged since, DRC/ERC and routing clean, the fab files there, every part in stock for the quantity
  with a package that matches its footprint (live), the version pinned in the spec, two-sided assembly. Exits 1 while
  anything says stop, so CI can gate an order on it.
- **Test pads**: `test_points: [3V3, VBUS, GND, SDA]` (or `{nets: [...], side: bottom, size: 1.5}`) puts a bare test
  pad on each net -- for the probes of the bring-up and the pogo pins of a production test fixture; on the back they
  suit a bed of nails. Nothing to buy or assemble (left out of the BOM and the placement file); the silkscreen names
  the net; `<name>-testpoints.csv` gives each pad's net and position in the placement file's frame for the fixture
  (also from `pcbsmith fab`). The review lists them and flags pads closer than 2.54 mm (standard 100-mil pogo pins),
  and the bring-up plan measures the rails at them.
- **`pcbsmith jig BUILD_DIR`** writes the spec of that board's pogo-pin test fixture: the same outline, a spring
  probe (P75 or P100, soldered into plated holes) under every test pad, alignment holes where the board's mounting
  holes are, and a header that brings every probed net to the tester -- a normal spec to extend (MCU, relays) and
  build. Pads on the back make a bed of nails underneath; pads on the front a fixture pressing from above (mirrored).
- **`pcbsmith diff OLD NEW`**: what changed between two revisions of a board (build folders or `.kicad_pcb` files,
  so edits made in KiCad count too) -- parts added, removed or changed (value, footprint, LCSC number, fitted), parts
  moved, rotated or flipped (a board that grew is not every part moving), the connections that changed net by net
  (a renamed net is one line; pins named from the spec the build recorded), size, routing, and the DRC and review
  counts of both builds. The re-review of rev B starts there; the MCP tool `pcbsmith_diff` gives an agent the same
  list to tell the user.
- **Where JLCPCB's order number goes**: `board: {order_number: true}` puts `JLCJLCJLCJLC` on the bottom silkscreen
  (`top` for the front) in a free spot -- clear of pads, parts, labels and the board text -- and the ordering steps say
  to pick *Order Number (Specify Position)*, so the number lands there and not across the front.

### Review
- **Protection at the connectors** in the review: USB data lines at a connector without an ESD array (USBLC6-2SC6
  suggested), and supplies that a non-USB connector feeds straight into a chip without reverse-polarity protection
  (screw terminals, barrel jacks, headers) -- a header that only brings a regulated rail out is left alone. A JST-PH
  battery connector gets the LiPo pack polarity warning (packs come wired either way round).
- **LED currents** in the review: (drive voltage - the color's forward voltage) / the series resistor, whether a
  rail, a GPIO (at its chip's supply voltage) or a status output that sinks it drives the LED -- above ~20 mA or
  below the forward voltage is flagged, under 0.5 mA called dim.
- **Linear regulator heat** in the review: (Vin - Vout) per 100 mA for every LDO, the current its package can shed
  (SOT-23 ~0.4 W, SOT-223 ~1 W), and with `currents:` on its output the actual watts -- too hot is flagged.
- **Crystal load capacitors** in the review: the two caps in series plus ~4 pF of stray against the crystal's load
  capacitance, with the value that would match. The 12 MHz crystal's note said 15-22 pF for a 20 pF crystal: it now
  says 33 pF (new basic value, C1663), and the RP2040 example uses them.
- **I2C addresses** in the review: for ~30 common chips (BME280, SHT3x, MPU-6050, DS3231, ADS1115, INA219, PCF8574,
  24xx EEPROMs, SSD1306...) the address their address pins select (GND, high, or SDA/SCL where the chip uses them);
  two parts on one address are flagged (an MPU-6050 and a DS3231 are both 0x68), a floating address pin too, and the
  bring-up plan's I2C scan says which addresses to expect.
- **Getting the firmware in** in the review: for each MCU and CPLD, the routes firmware can take -- USB, UART, SWD,
  JTAG, ISP -- whose pins reach a connector, test pads or a USB-UART bridge, and whether they work on a blank chip.
  A board no programmer can reach is flagged (an STM32F103 has no USB bootloader in ROM: without its SWD header or
  UART1 its first firmware cannot go in), and a missing SWD/JTAG header is noted for debugging.
- **ESP32 strapping pins** in the design review (and so in `pcbsmith check`): an ESP32-C3/C6/H2 whose GPIO8 is not
  pulled up (it must be high at reset for the download mode and has no pull of its own -- an LED to the rail is not
  enough), an ESP32-S2/S3 with GPIO46 or GPIO45 pulled high, a classic ESP32 with GPIO12 (flash voltage) or GPIO2
  pulled high.
- The review's decoupling distances are fairer: an ESD array's VBUS pin (a clamp reference) is not asked for a
  capacitor, and a BGA's inner balls are measured with 3 mm more allowance (their capacitors sit at the edge or
  underneath). `pcbsmith doctor` says whether OpenSCAD is there for `pcbsmith case --stl`.

### Parts and ordering
- **Stand-ins for parts that are short**: `pcbsmith stock` (and the MCP tool) lists in-stock parts that can take
  the place of one JLCPCB is out of or low on -- the same model under another listing, or a chip resistor / MLCC of
  the same value and package rated at least as well (voltage, tolerance, power, dielectric), basic parts first --
  and points out the basic equivalent of an extended resistor or capacitor (no loading fee). Suggestions to confirm,
  never swapped silently.
- **Footprint against the part number**: `pcbsmith stock` compares the package LCSC lists for every part with the
  footprint on the board and flags clear disagreements -- a 0805 part number on a 0603 footprint, SOP-8 on an
  SOIC-16, a 7x7 mm QFN on an 8x8 mm one -- as a wrong part number or a wrong footprint. The curated library passes
  (scripts/verify_curated_parts.py checks it too).
- **Two-sided assembly costs more**: when parts would be placed on both sides, the report says so -- JLCPCB does that
  only with Standard PCBA (a stencil and setup per side, several times the Economic one-side price) -- and how to
  avoid it (move them on top, or `dnp` to fit them by hand). Test pads and through-hole parts do not count.

### Boards
- **Decoupling capacitors placed first**: of the parts hinted `near:` an IC pin, capacitors between a rail and ground
  now take their spots before same-size series resistors and pull-ups. Across the 18 examples, power pins with their
  capacitor within 3 mm went from 33 to 43 of 69 (RP2040: 5 → 10 of 15), all still routed with 0 DRC errors.
- The fixture `pcbsmith jig` writes for the flagship checks clean: probes closer than their square outlines allow
  are no longer reported as overlapping (round courtyards are compared as circles), and nets that only join probes
  and a header are not taken for an I2C bus that needs pull-ups.
- The browser router looks further out (3 mm) for room for a plane via next to a crowded pad.

### Examples
- `esp32c3-weather` (the flagship) now does what the review asks for: a USBLC6-2SC6 protects the USB data lines right
  next to the connector, test pads on the back (3V3, VBUS, GND, SDA, SCL) take a pogo-pin fixture, and a 10k
  pull-up on IO8 (it drove only the status LED, which left the strapping pin at a level the chip may read as low:
  the BOOT button could fail to start the download mode) -- still 49 × 36 mm, DRC/ERC clean, the USB pair matched.
- `motor-driver`: the 100 nF capacitor now sits at VM1 (2 mm) instead of 9 mm away, the 10 uF bulk at VM2/VM3.
- `ortho-4x12`: the ATmega32U4 turned so its crystal pins face free board: the crystal is 2 mm from XTAL1 (was 10).
- `stm32f103-usb`: the STM32 turned the same way: the crystal 4 mm from OSC_IN (was 8) and nothing routed under it.

### Agents and web
- **`pcbsmith check --review`** runs the production review on the placement in about a second (scope and the items
  that need attention: LED currents, LDO heat, protection, decoupling...), and the MCP check tool always returns it --
  an agent can fix those before the slow build.
- The website shows ten of the example boards in their printed case ("Case": the real board in the base, the lid
  lifted above it), and its fab downloads are the current builds.
- MCP tools `pcbsmith_jig`, `pcbsmith_diff`, `pcbsmith_case` and `pcbsmith_preflight` (15 tools); the
  playground's Review tab downloads the checklist as Markdown, and test pads work in the browser too.

### Fixes
- **A rebuild on another day no longer lapses a sign-off.** The board fingerprint counted the title-block date that
  KiCad files carry, so rebuilding an unchanged spec the next day reset the review's ticks and invalidated the
  sign-off. It now leaves the date out; reviews and sign-offs recorded by 0.5/0.6 are still recognised.

### Robustness
- A spec of the wrong shape anywhere -- `parts:` or `nets:` that are not mappings, a net that is a number, a header
  `count: near`, a ring with a broken `ref_start`, `cutouts` that is not a list -- is an error that says what to
  write, never a Python traceback (found by mutating every example a few thousand times). A net may also be written
  as one string of pins (`GND: "U1.GND C1.2"`) when `matrix:`, `ring:` or `test_points:` add to it.


**Install / upgrade:** `pip install -U pcbsmith` (use `-i https://pypi.org/simple` if your mirror lags) · Docker `ghcr.io/wellkilo/pcbsmith:0.7.0` · GitHub Action `uses: wellkilo/pcbsmith@v0.7.0`

**Full changelog**: https://github.com/wellkilo/pcbsmith/compare/v0.6.0...v0.7.0

