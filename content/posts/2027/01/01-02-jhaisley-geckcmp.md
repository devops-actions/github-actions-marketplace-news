---
title: geckcmp
date: 2027-01-01 02:35:47 +00:00
tags:
  - jhaisley
  - GitHub Actions
draft: false
repo: https://github.com/jhaisley/geckcmp
marketplace: https://github.com/marketplace/actions/geckcmp
version: v0.3.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates the compilation of Fallout: New Vegas scripts from native GECK syntax into compiled script records within a plugin. It ensures accurate reproduction of bytecode by comparing the results with the original GECK-generated output. The action includes the extraction of game command tables and supports real-time updates using a running GECK instance, while also providing options for dry runs and embedding scripts inside other records.
---


Version updated for **https://github.com/jhaisley/geckcmp** to version **v0.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/geckcmp) to find the latest changes.

## Action Summary

This GitHub Action automates the compilation of Fallout: New Vegas scripts from native GECK syntax into compiled script records within a plugin. It ensures accurate reproduction of bytecode by comparing the results with the original GECK-generated output. The action includes the extraction of game command tables and supports real-time updates using a running GECK instance, while also providing options for dry runs and embedding scripts inside other records.

## What's Changed

geckcmp now compiles the scripts embedded in dialogue, quests and terminals, creates new script records, and refuses source the GECK would refuse. It also handles the newest xNVSE plugins and a few more GECK quirks.

## Changed: geckcmp refuses what the GECK refuses

Before, geckcmp compiled some source the GECK rejects, and the scripts then misbehaved in game. Now these are compile errors, with the GECK's own messages where it has one:

- a form of the wrong type for a command's parameter ("TestItem is a MISC, not valid for parameter 1 (Actor Base) of SetEssential");
- a non-persistent reference named in a script record;
- a Begin block, `if` or loop left open, commands outside a Begin block, a missing `scn`;
- a missing required argument, a command called on a quest or a number variable, an axis that isn't X, Y or Z;
- `let` without an assignment, and a variable declared again with another type.

**A build that compiled bad source under v0.2.1 can now stop with an error.** Each check was run against every GECK-compiled script in the masters and the mod tests, and relaxed wherever the GECK accepts more. Leniencies that shipped scripts rely on still compile, and `compile` prints a warning for each when compiling from a `.gek` file ([the full list](https://github.com/jhaisley/geckcmp/blob/v0.3.0/docs/known-differences.md)).

## New

- **Embedded scripts:** `verify --embedded` and `compile --embedded` handle the scripts stored inside other records: terminal menu items, dialogue results, quest-stage and package results. `--scripts src/` takes their sources as `<Record>.<n>.gek`.
- **New script records:** a `.gek` file with no record in the plugin gets a new script record (`; geckcmp: quest` sets the type when it can't be inferred).
- **`ForEachAlt`**, xNVSE's faster array loop, which writes each value (and key) straight into variables. In an in-game test it ran about 6 to 7 times faster than `ForEach` over 50,000 elements.
- **ITR NVSE** commands, and tables from xNVSE 6.4.9, JohnnyGuitar 5.28 and ShowOff 1.84. A record compiled before a command was renamed or registered again by another plugin keeps the command it was compiled with (`JIP_ar_Cat`, `SetLinkedReference`). The `tools/` source checks now cover ITR NVSE and ShowOff too.
- **Exit codes:** `verify` exits 3 when scripts differ and 4 when it finds none.

## More of the GECK and xNVSE

- `*` ending a command's arguments, a quoted EditorID before a `.`, hex FormIDs as objects, a placed reference for an actor-base parameter, `.Cmd` with no reference.
- Quirks The Frontier relies on: `a && && b`, a comma after a number (`if a == 1, b == 1`), `--60`, `GetAngle zang`, extra arguments to a vanilla command, and `let` with no assignment in a record an older xNVSE compiled.
- An array parameter in a `Begin Function` header's local array list, and a form held twice in the reference list chosen separately inside xNVSE expressions.

## Security and robustness

- The GitHub Action downloads the release matching its own ref and verifies it against `SHA256SUMS` (v0.2.1 and earlier have none, which only draws a warning). Workflows are pinned by SHA and read-only by default.
- Plugin text is escaped before printing, plugins are saved in place through a complete temporary file, FormIDs a plugin can't reach are never written, and record nesting is limited.
- `extract --live` scans the full address range with minimal access rights, and a mismatch with the vanilla table is an error unless `--allow-mismatch` is given.

## How well it matches the GECK

- Vanilla and DLC masters: 3,703 of 3,710 scripts, unchanged, and 11,091 of 11,105 embedded scripts ([known differences](https://github.com/jhaisley/geckcmp/blob/v0.3.0/docs/known-differences.md)).
- 35 xNVSE-heavy mod plugins: 5,677 of 5,719 scripts, up from 5,671, and 17,906 of 17,956 embedded scripts.
- Mods tested outside that list: Mojave Arsenal 20 of 20, and The Frontier 2,744 of 2,761 (10,181 of 10,195 embedded). What's left in all of these are stale records and commands from plugins that weren't installed for the test ([mod tests](https://github.com/jhaisley/geckcmp/blob/v0.3.0/docs/mod-tests.md)).

## Upgrading

Download the archive for your platform and replace the binary. To pick up ITR NVSE or newer plugin versions, rerun `geckcmp extract --live` with them loaded in the GECK. With the GitHub Action, change `uses: jhaisley/geckcmp@v0.2.1` to `@v0.3.0`.

## Feedback

Please open an issue for scripts where `verify` doesn't match, or syntax it doesn't handle. The plugin and script name are enough to start with.

