---
title: "Scratchsmith"
date: 2027-01-02 09:20:12 +00:00
tags:
  - "schubydoo"
  - GitHub Actions
draft: false
repo: "https://github.com/schubydoo/scratchsmith"
marketplace: "https://github.com/marketplace/actions/scratchsmith"
version: "v2.11.0"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "Scratchsmith packs compiled Linux programs and their dependencies into a small container image, running as a non-root user without a Dockerfile. It automates tasks like writing an SBOM (Software Bill of Materials) and scanning images for vulnerabilities. The action helps streamline the process of creating lightweight, secure container images from existing binaries."
---


Version updated for **https://github.com/schubydoo/scratchsmith** to version **v2.11.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/scratchsmith) to find the latest changes.

## Action Summary

Scratchsmith packs compiled Linux programs and their dependencies into a small container image, running as a non-root user without a Dockerfile. It automates tasks like writing an SBOM (Software Bill of Materials) and scanning images for vulnerabilities. The action helps streamline the process of creating lightweight, secure container images from existing binaries.

## What's Changed

## Features

### `pack github` checks which repository signed a release file ([#1405](https://github.com/schubydoo/scratchsmith/pull/1405))

With `--asset-bundle`, name the repository that the signature must come from with `--asset-certificate-github-workflow-repository`, or the same key in `[fetch]`. If it comes from another one, the pack exits `1`. Without it, if the issuer is that of GitHub Actions and cosign does not confirm the repository of the release, a new warning says so, and the exit code stays the same. The identity of a shared workflow is the same for each repository that calls it: see [The repository of a signature](https://schubydoo.github.io/scratchsmith/latest/pack-go/#the-repository-of-a-signature).

### A confined build cannot make a namespace on Linux 7.4 ([#1396](https://github.com/schubydoo/scratchsmith/pull/1396))

On Linux 7.4 or later, a build with `pack go --cgo-confine` can no longer make or join a namespace, such as a user namespace, also as root. The same holds for the package tools with `--packages-confine`. A build whose compiler needs a namespace, such as a wrapper that runs `unshare`, now exits `1` where it exited `0`: set `CC` to the compiler itself. On an older kernel nothing changes.

### `pack go --cgo-confine` also confines a build with cgo off ([#1399](https://github.com/schubydoo/scratchsmith/pull/1399))

Without `--cgo`, `pack go --cgo-confine` (or `cgo-confine = true` in `[fetch]`) exited `2`. It now builds with cgo off and confines that build, so an assembly file in a module can no longer include a file outside the folders that the build can read. The text report then says `confined build, cgo off`. If a source on the command line replaces a `[fetch]` table, a new warning says so when that drops `cgo = true` from such a build, or `cgo-confine = true` from a build with cgo off.

### `diff` names FIFOs, sockets and devices ([#1386](https://github.com/schubydoo/scratchsmith/pull/1386))

`diff` now lists each FIFO, socket or device that is in only one tree, or whose type or device number differs, in the text and in the new JSON field `special_files`. Up to 2.10.0, it skipped them and could print `no changes`. If nothing else differs, `--exit-code` still exits `0`, and a new warning says that 3.0 exits `1`.

### `pack github` checks GitHub's attestation of a release file ([#1402](https://github.com/schubydoo/scratchsmith/pull/1402))

Use `--asset-attestation`, or `asset-attestation = true` in `[fetch]`, with `--asset-certificate-identity` or its pattern form. cosign 2.6 or later then checks that a workflow run of the repository that you named, with that identity, attested the file. If not, the pack exits `1`. The JSON report lists `github-attestation` in `source.verified`. The repository must be public when the file is built. See [Check GitHub's attestation of the file](https://schubydoo.github.io/scratchsmith/latest/pack-go/#check-githubs-attestation-of-the-file).

### `pack` warns about a library name that leads to a `glibc-hwcaps` copy ([#1403](https://github.com/schubydoo/scratchsmith/pull/1403))

If the image's loader cache leads a CPU without the level to a copy from a `glibc-hwcaps` directory, or to no library, `pack` now warns with the library name and the path from that directory. A program that opens that name there can crash, or not find the library. Add a baseline copy with that name by `--include`, or leave the copy out. The exit code does not change.

### The image of a 386, arm, riscv64, ppc64le or s390x program names its own architecture ([#1400](https://github.com/schubydoo/scratchsmith/pull/1400))

`pack` now marks such an image with the program's architecture, such as `386`. Up to 2.10.0, it got the mark of the host, such as `amd64`. So the image has a new digest, and `docker run --platform linux/amd64` refuses a `386` image: name `linux/386`, or leave the option out. For any other architecture but amd64 and arm64, the mark is still the host's, and `pack` now warns. With `--runtime nerdctl`, `pack` now also loads an arm64 image on an amd64 host and the other way round, which failed before. See [the list](https://schubydoo.github.io/scratchsmith/latest/platforms/#the-architecture-of-the-image).

### `lint` recognizes a PIE of an older linker ([#1390](https://github.com/schubydoo/scratchsmith/pull/1390))

An older linker, such as gold 2.29 of Amazon Linux 2, does not set the `DF_1_PIE` flag, and `lint` reported `PIE: no` for its programs. It now also reports PIE for a file of ELF type `DYN` that names a loader and has a `DT_DEBUG` entry, so `lint --fail-on no-pie` goes from exit `1` to `0` for it. A static PIE without the flag still reads as no PIE.

### `lint` shows `unknown` for the canary and fortify of a static program ([#1390](https://github.com/schubydoo/scratchsmith/pull/1390))

A static program takes no symbol from a library, so `lint` cannot check either, and `no` was a guess. The JSON report has the new field `canary_detectable`, which is `false` for such a program, and `fortify_detectable` is now `false` there too (it was `true`). `--fail-on no-canary` and `no-fortify` still exit `1` for it, unless it has such a symbol itself, and now warn that they cannot be checked.

### `pack` takes dynamic musl programs for arm64 ([#1392](https://github.com/schubydoo/scratchsmith/pull/1392))

`pack` and `graph` now take a dynamic musl program for arm64, such as one built on arm64 Alpine, by the same rules as one for x86_64. `pack go --cgo` also works on arm64 Alpine. Up to 2.10.0, all three exited `1` for such a program, and now they exit `0` if every library is found. Other architectures, and `pack --sysroot` with a musl program, are still refused.

### `pack go --platform` builds for the other architecture ([#1404](https://github.com/schubydoo/scratchsmith/pull/1404))

`pack go --platform linux/arm64` builds an arm64 program on an amd64 host and packs it in an image for arm64, and `linux/amd64` does the same on an arm64 host. The key is `platform` in `[fetch]`. It works with cgo off only: `--cgo` with another platform than the host's, and any other value, exit `2`. See [Build for another platform](https://schubydoo.github.io/scratchsmith/latest/pack-go/#build-for-another-platform).

### `post-pack` hooks run with `pack go` and `pack github` ([#1398](https://github.com/schubydoo/scratchsmith/pull/1398))

A `[hooks]` table that lists only `post-pack` commands now works with `pack go`, `pack github` and `[fetch]`. Up to 2.10.0, such a pack exited `2`. The report file of the hook names the source, and `SCRATCHSMITH_BINARY` is a temporary file that is removed when the pack ends. A table with a `pre-pack` command still exits `2`, and the message now names `pre-pack`. See [Hooks](https://schubydoo.github.io/scratchsmith/latest/ci/#run-your-own-steps-before-and-after-a-pack).

### `--smoke` warns if the program probably crashed ([#1389](https://github.com/schubydoo/scratchsmith/pull/1389))

If the smoke run exits with a code that usually means a crash (`132` to `136`, `139` or `159`), `pack --smoke` now warns, names the signal and quotes the container's messages. The text report then no longer says `smoke-run ok`. Up to 2.10.0, `pack` did not warn about the crash. The exit code stays `0`, and `smoke_ok` stays `true`.

### A `--sysroot` image no longer depends on the `ldconfig` of the host ([#1406](https://github.com/schubydoo/scratchsmith/pull/1406))

For a glibc program of the host's architecture, `pack --sysroot` now writes `/etc/ld.so.cache` itself on x86_64 and arm64, so it also works on a host with no `ldconfig`. Up to 2.10.0, another glibc version on the host gave the image another digest. The digest of these images changes once, and an image can be a few KB larger, so a tight `--max-size` can now fail. If a library that a program needs or `--include` names is in a `glibc-hwcaps` directory, `pack` still runs `ldconfig`.

### `unpack` takes a layer of up to 16 GiB ([#1401](https://github.com/schubydoo/scratchsmith/pull/1401))

Up to 2.10.0, `unpack` exited `1` for a layer of more than 2 GiB, which many machine-learning images have. It now exits `0` for one of up to 16 GiB, and the limit for all layers of an image together stays at 16 GiB. `unpack` [needs disk space](https://schubydoo.github.io/scratchsmith/latest/inspect/#temporary-files-and-the-disk-space-that-unpack-needs) for the image and for its largest layer: about 32 GiB at these limits, or about 48 GiB for an archive from a pipe, and more if it has many small files. If you unpack archives that you do not trust on a small disk, use a file system of its own or a quota.

### Fail a script on a whiteout that container runtimes read in different ways ([#1387](https://github.com/schubydoo/scratchsmith/pull/1387))

The JSON report of `unpack` has a new field, `whiteouts_ambiguous`. It is `true` when `unpack` warns about such a whiteout, which 2.10.0 showed only on standard error. To fail on it, run `jq -e '.whiteouts_ambiguous == false'` on the report. The warning and the exit code do not change.

## Fixes

### The loader cache of another architecture lists a library such as `plugin.so` ([#1406](https://github.com/schubydoo/scratchsmith/pull/1406))

In an image for another architecture than the host's, `/etc/ld.so.cache` left out a library whose soname is no usual library name, such as `plugin.so`, if a copy with that name was beside it. A program then did not find `plugin.so` by its name in a directory that the loader does not search by itself, such as `/opt/lib`. The cache now lists it, as `ldconfig` does.

### A Ctrl-C ends scratchsmith by the signal each time ([#1395](https://github.com/schubydoo/scratchsmith/pull/1395))

A terminal sends a Ctrl-C to scratchsmith and also to `cosign sign`, `cosign attest`, `strip`, `upx`, `localedef` and the container engine's command. If such a tool ended first, scratchsmith could report it as failed and exit `1`, and did so often for the engine's `load` without `--smoke`. It now ends by SIGINT each time, as [documented](https://schubydoo.github.io/scratchsmith/latest/reference/#a-run-ended-by-a-signal). The same holds for a Ctrl-\ (SIGQUIT).

### A `glibc-hwcaps` copy no longer hides the baseline copy of a library ([#1403](https://github.com/schubydoo/scratchsmith/pull/1403))

An image can have a library from a `glibc-hwcaps` directory, such as `glibc-hwcaps/x86-64-v4`, and its baseline copy from another directory, by `--include` or because a program needs it. If scratchsmith finds an order of the library directories for it, a program that opens the library by name now gets the baseline on a CPU without that level. With 2.10.0, it could get the other copy there and crash. A CPU with the level can now get the baseline where 2.10.0 gave it the faster copy. In such an image, `/etc/ld.so.conf` and `/etc/ld.so.cache` can change.

### A registry that pauses for 30 seconds no longer ends a push ([#1393](https://github.com/schubydoo/scratchsmith/pull/1393))

`--push`, `index` and `verify` could fail with `Operation timed out (os error 110)` if the registry stopped reading an upload for 30 seconds, or if the network lost a packet or was down for a few seconds while the registry was silent. They now go on, with a warning after 60 seconds. A download of `pack github` gets through such an outage too, and still fails after 60 seconds without data. If the network goes down for good during an upload, the command now usually takes about 15 to 30 minutes to exit `1`.

### `pack --init` warns of a library that does not fit a tini of the other ARM float type ([#1385](https://github.com/schubydoo/scratchsmith/pull/1385))

If a static 32-bit ARM program is hard-float and a dynamic tini is soft-float, or the other way round, `pack` now warns of a library that does not fit that tini. 2.10.0 left this warning out, and the one on a tini whose loader path probably leads to no loader. The warning on a library names 3.0 only if the library does not fit the program either. The image and the exit code do not change.

### `unpack` warns of an entry for the image root that is not a directory ([#1394](https://github.com/schubydoo/scratchsmith/pull/1394))

If a layer has an entry such as `.` or `/.` that is a file, link, device or FIFO, `unpack` now prints one warning. Some container runtimes, such as podman 5.8.7 and 6.2, refuse that layer, and 2.10.0 said nothing. `unpack` still leaves the entry out, and the exit code and the JSON fields do not change.

## Deprecated

### `--asset-bundle` with a signature from another repository ([#1405](https://github.com/schubydoo/scratchsmith/pull/1405))

If the issuer is that of GitHub Actions and the signature is not from the repository of the release, `pack github` goes on with a warning in 2.x. 3.0 refuses the file. If another repository signs it, name that one with `--asset-certificate-github-workflow-repository`. See [Deprecations](https://schubydoo.github.io/scratchsmith/latest/deprecations/#asset-bundle-other-repository).

### `diff --exit-code` with exit code 0 for special files ([#1386](https://github.com/schubydoo/scratchsmith/pull/1386))

If two trees differ only in FIFOs, sockets or devices, `diff --exit-code` exits `0` in 2.x. 3.0 exits `1`. If your gate must not see these files, remove them from both trees first. See [Deprecations](https://schubydoo.github.io/scratchsmith/latest/deprecations/#diff-special-files).
