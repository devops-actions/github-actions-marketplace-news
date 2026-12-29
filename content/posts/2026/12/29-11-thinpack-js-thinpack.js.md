---
title: Pack with Thinpack
date: 2026-12-29 11:15:01 +00:00
tags:
  - thinpack-js
  - GitHub Actions
draft: false
repo: https://github.com/thinpack-js/thinpack.js
marketplace: https://github.com/marketplace/actions/pack-with-thinpack
version: v0.8.17
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action automates the process of packaging a Node.js Command Line Interface (CLI) into a compact single executable using Thinpack.js. It links only the necessary built-in modules used by the CLI, resulting in significantly smaller executables compared to traditional fat binaries. This approach reduces both the size and startup time of CLIs, making them more portable across different environments without requiring Node.js or other runtime dependencies.
---


Version updated for **https://github.com/thinpack-js/thinpack.js** to version **v0.8.17**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pack-with-thinpack) to find the latest changes.

## Action Summary

This GitHub Action automates the process of packaging a Node.js Command Line Interface (CLI) into a compact single executable using Thinpack.js. It links only the necessary built-in modules used by the CLI, resulting in significantly smaller executables compared to traditional fat binaries. This approach reduces both the size and startup time of CLIs, making them more portable across different environments without requiring Node.js or other runtime dependencies.

## What's Changed

## What's new in 0.8.17

- **Security hardening for packed executables (#748).** Eliminated arbitrary JavaScript execution via caller-supplied `THINPACK_INTERNAL_*` environment variables on packed executables: replaced env-var fork/self-exec dispatch with a structured `StartupIntent` sent over a kernel-authenticated parent-to-child channel (`AF_UNIX` `SOCK_STREAM` socketpair verified via `SO_PEERCRED` on Linux or `proc_pidinfo`/`proc_pidpath` on macOS plus same-executable inode identity; parent-image verification on Windows), gated behind both compiled and manifest `child_process` capabilities and `!is_secure_execution()` (`AT_SECURE` / `issetugid` / `euid != uid || egid != gid`). Unconditionally scrub `THINPACK_INTERNAL_*` and ignore host-only `THINPACK_INTERNAL_{WAMR_LIB,CONDITIONS,TRACE}` on packed binaries; disable on-disk bytecode cache and `THINPACK_WAMR_LIB` under secure execution.
- **Linux ELF `.note.thinpack` (`SHT_NOTE`) payload section & fail-closed packed marker (#748).** Moved Linux ELF payloads from fragile EOF overlays into a proper non-alloc `SHT_NOTE` `.note.thinpack` section built on `object::elf` that survives `strip`, `strip --strip-all`, `strip --strip-unneeded`, and `eu-strip`. Embedded a non-strippable `.data` packed-mode marker so packed executables stripped of their payload immediately fail closed instead of silently degrading into an `-e`/stdin interpreter.
- **Linux systems reliability & `node:fs` raw non-UTF-8 path fidelity (#748, #747).**
  - Stopped `thinpack-resolve` at the `/__thinpack__` virtual root so packed executables never probe host `/package.json` or `/node_modules`.
  - Enforced `fs::canonicalize` project-root containment on `--include` paths/directories and rejected FIFOs/sockets/device files instead of hanging.
  - Switched artifact output to atomic `tempfile::Builder` (`0o777 & !umask` at open) + `persist`, eliminating `ETXTBSY` when overwriting running binaries, partial writes on crash, and post-write `chmod` TOCTOU; opened `/proc/self/exe` directly on Linux so `memfd_create`/`fexecve` works cleanly.
  - Made Unix `thinpack run` `exec()` directly into `thinpack-rt` (eliminating idle parent processes and `SIGTERM` orphans) and added `signal-hook-registry` signal forwarding + Unix WCE signal re-raising for `--check-pack`, `trace`, and `warm-cache`.
  - Replaced bare `println!`/`eprintln!` across `thinpack-cli` and `thinpack-rt` with fallible writers so writing to `/dev/full` (`ENOSPC`) exits non-zero cleanly instead of panicking with `SIGABRT`; routed default `console.log`/`console.error` through `Console`'s `ignoreErrors` path so `cli | head -n 1` exits `0` cleanly like Node.js while `process.stdout.write` preserves `EPIPE` error events.
  - Preserved raw non-UTF-8 Linux filename bytes end-to-end across `node:fs` (`readdir`, `opendir`, `realpath`, `readlink`, `mkdtemp`, and `Buffer`/`Uint8Array` input paths across all sync/async ops); tightened Unix `thinpack-secure-fs` directory verification with `rustix` `O_DIRECTORY | O_NOFOLLOW` + `fstat`/`fchmod` and ignored relative `XDG_CACHE_HOME`; fixed Windows `kill(0)` `STILL_ACTIVE`, bigint `cpSync` stat, and serialized Windows fd-position I/O (#747).
- **CLI ops UX, installer hygiene & documentation accuracy (#748).** Added `-q`/`--quiet`, `-v`/`--verbose`, and `--json` across CLI commands; unified `thinpack pack` human progress + summary on `stderr` (keeping `--json` on `stdout`); suppressed false-positive cwd asset warnings for `fs.readdirSync(".")`; rejected `-o /dev/null` early before analysis/linking; fixed `scripts/install.sh` 3-part glibc version parsing (`2.39.1`) and exact `SHA256SUMS` matching; hardened `wget` fallback (`--https-only`, `--user-agent`, `--tries=4`); and synced README/benchmark size tables with the `v0.8.17` Debian 12 Size CI baseline.

## Upgrading from 0.8.16

Upgrade the CLI, `host/` tool, and adjacent link kit together to pick up the security hardening, ELF `.note.thinpack` format, Linux I/O fixes, and CLI `--json`/`-q`/`-v` flags. `TEMPLATE_API` remains `4`, and `process.versions.thinpack` reports `0.8.17`.

## Install

```sh
npx thinpack pack hello.js -o hello
# or via Homebrew (macOS & Linux)
brew install thinpack-js/tap/thinpack
# or via shell script
curl -fsSL https://raw.githubusercontent.com/thinpack-js/thinpack.js/v0.8.17/scripts/install.sh | THINPACK_VERSION=v0.8.17 sh
```

For manual downloads, verify the archive against `SHA256SUMS` and keep the extracted CLI, `host/` tool and `link-kit/` together.

[Full changelog](https://github.com/thinpack-js/thinpack.js/compare/v0.8.16...v0.8.17)

