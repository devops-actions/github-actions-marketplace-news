---
title: Scratchsmith
date: 2026-12-13 14:57:24 +00:00
tags:
  - schubydoo
  - GitHub Actions
draft: false
repo: https://github.com/schubydoo/scratchsmith
marketplace: https://github.com/marketplace/actions/scratchsmith
version: v2.6.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Scratchsmith is a tool that builds a minimal, non-root OCI image from a prebuilt dynamic Linux binary and its shared libraries, eliminating the need for Dockerfiles. It automates tasks such as packaging binaries into lightweight images without root privileges, scanning for vulnerabilities, generating Software Bill of Materials (SBOMs), and signing pushed images. The action is designed to simplify containerization processes, especially for binaries that are difficult or impossible to statically compile or are based on glibc with complex dependencies.
---


Version updated for **https://github.com/schubydoo/scratchsmith** to version **v2.6.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/scratchsmith) to find the latest changes.

## Action Summary

Scratchsmith is a tool that builds a minimal, non-root OCI image from a prebuilt dynamic Linux binary and its shared libraries, eliminating the need for Dockerfiles. It automates tasks such as packaging binaries into lightweight images without root privileges, scanning for vulnerabilities, generating Software Bill of Materials (SBOMs), and signing pushed images. The action is designed to simplify containerization processes, especially for binaries that are difficult or impossible to statically compile or are based on glibc with complex dependencies.

## What's Changed

## Features

### Four command lines that worked in 2.5.0 now print a deprecation warning ([#786](https://github.com/schubydoo/scratchsmith/pull/786))

Each of these still works and keeps its exit code, but prints a warning on standard error. 3.0 will refuse it or fail the pack:

- an empty uid, or a uid of only whitespace, in `--user` or the `user` key
- `index --sign` with a source named by a tag
- a `--smoke` run that exits 125, or that follows a library-version warning
- `--upx` with `--sbom` or `--scan`, or with `--scan-fail-on` for a program that is not Go

The Deprecated section below says what to do for each. Also, `--user` now warns that the image runs as root for any spelling of uid 0, such as `00`.

## Fixes

### `install.sh` and the GitHub Action find the latest release without the GitHub API ([#786](https://github.com/schubydoo/scratchsmith/pull/786))

Both used to ask the GitHub REST API for the latest release. On a busy runner or a shared network, that API's hourly limit sometimes failed the install. They now follow the github.com redirect to the latest tag, and the action no longer sends its `GITHUB_TOKEN` anywhere. You need to change nothing.

## Security

### The docs say what a `pack go --cgo` build can read ([#728](https://github.com/schubydoo/scratchsmith/pull/728))

The C code that a `--cgo` build compiles can copy any file you can read into the image. scratchsmith does not confine that build. Use `--cgo` only for a module that you trust to run as yourself, or pack in an account that holds no secrets. See [Build with cgo](https://schubydoo.github.io/scratchsmith/usage/#build-with-cgo).

### In GitHub Actions, scratchsmith's output can no longer run workflow commands ([#753](https://github.com/schubydoo/scratchsmith/pull/753))

Workflow commands are output lines, such as `::error::`, that make the GitHub runner act. When `GITHUB_ACTIONS` is `true`, scratchsmith now disarms them in its own output and in hook output. So a name from a packed binary cannot send one. A hook's `::add-mask::` line still works, but other commands from a hook, such as `::group::`, stop working. If you start scratchsmith with `docker run` in a job, pass `-e GITHUB_ACTIONS`. See [In CI](https://schubydoo.github.io/scratchsmith/usage/#in-ci).

On every host, the first line of the `graph` text output now starts with `binary: `, so a name from the binary cannot start that line. If a script reads `graph` text output, read `graph --format json` instead, which is unchanged.

### `--deny` and `--require` match every name a library has in the image ([#741](https://github.com/schubydoo/scratchsmith/pull/741))

Before, a denied library still shipped when the binary named it by a path or by another link, or when `--add-binary` added it. Such a pack now fails with exit `1`, and a `--require` of an added library is now met. Only a pack that shipped a library on your own `--deny` list fails. See [Gate on libraries](https://schubydoo.github.io/scratchsmith/usage/#gate-on-libraries).

### Names and tool messages are escaped in errors and warnings ([#786](https://github.com/schubydoo/scratchsmith/pull/786))

Errors and warnings now escape file names, tool messages and registry answers. So none of them can forge a line of output or rewrite the terminal. A quote, apostrophe or backslash in a path now shows with a backslash, also in the `warnings` list of `--format json`. An error that quotes a tool, such as cosign, syft or a `--smoke` run, now shows only its last lines, each indented with `  | `. If a script matches a path or a tool message in an error or warning, match the new form.

### The GHCR image check now names the exact release tag ([#747](https://github.com/schubydoo/scratchsmith/pull/747))

The `cosign verify` command in the docs used to accept a signature made at any tag. It now names the tag of the version you check, such as `v2.6.0`. If you saved the old command, copy the new one from [Verifying releases](https://schubydoo.github.io/scratchsmith/verifying/). The `:toolbox` tag now moves only for a full release, never for a pre-release.

### `lint --fail-on no-nx` reads every `PT_GNU_STACK` entry ([#759](https://github.com/schubydoo/scratchsmith/pull/759))

A binary's `PT_GNU_STACK` entry says whether its stack can run code (NX). `lint` read only the first such entry, but the kernel uses the last. A binary whose later entry makes the stack executable now reports `nx: false` and fails `--fail-on no-nx` with exit `1`. Linkers write one entry, so normal binaries are not affected.

### `pack` keeps its temporary files private to your user ([#717](https://github.com/schubydoo/scratchsmith/pull/717))

Other local users often had read access to the temporary directories of `pack`. They are now readable only by you (mode 0700), whatever your default file permissions. The archive that `pack` hands to the container engine is readable only by you, too. `--tmp` now sets the image's `/tmp` mode without following a link swapped in at that path.

### Refused: crafted or swapped libraries in `pack` ([#786](https://github.com/schubydoo/scratchsmith/pull/786))

`pack` now fails with exit `1` on files that no normal build makes:

- an ELF whose library names or search paths are longer, or more numerous, than any loader accepts
- a library whose soname has a `..` part, which made `ldconfig` write a link elsewhere in the image, or on the host with an older `ldconfig`
- an NSS module (a glibc lookup plugin) that is not a library for libc's machine, such as a link to a host file
- a library, the loader or an `--include` file that someone replaced at its path while `pack` ran

`graph` refuses the oversized ELF too, and `lint` stops reading its names at the same limit. If an NSS module is refused, leave it out with `--nss`, such as `--nss files`. If a soname is refused, rebuild the library with a plain soname. See [Deprecations](https://schubydoo.github.io/scratchsmith/deprecations/#refused-without-a-deprecation-cycle).

### Refused: sending a registry password over plain `http` ([#726](https://github.com/schubydoo/scratchsmith/pull/726))

Registries such as Docker Hub and GHCR trade your password for a token at an address they name. `--push`, `index` and `verify` now send it only to an `https` address, and never across a redirect. A registry on this machine (`localhost`) can still use `http`. Otherwise the command fails with exit `1` and names the address. If your own registry fails this way, set its token service to an `https` address.

### Refused: a `--smoke` run in which the program never started ([#759](https://github.com/schubydoo/scratchsmith/pull/759))

`--smoke` used to pass a run in which glibc's loader refused a library version, such as `version 'GLIBC_2.38' not found`. The loader is the part of glibc that starts a program, so the program never ran. That run now fails the pack with exit `1` and quotes the loader's message. If you hit this, pack on a host whose glibc is at least the version named.

### `--sysroot` no longer reaches host files through links in the root ([#786](https://github.com/schubydoo/scratchsmith/pull/786))

Under `--sysroot`, every link in the root is now followed inside the root, as a chroot follows it. These cases now fail with exit `1`:

- a link at the binary, or at an `--add-binary` or `--add-file` source, whose target is not in the root (`graph` fails too)
- a relative `PT_INTERP`, the loader path written in the binary
- a package database that links out of the root, or that scratchsmith cannot list, with `sbom` or `image` in `--packages` (other `--packages` values warn)

If the database is refused, replace the link with the file it names, or make the directory readable. Otherwise, pack with `--packages none`. Also, a `$ORIGIN` in a file at the top of the root now names the root itself, not the directory beside it. See [Deprecations](https://schubydoo.github.io/scratchsmith/deprecations/#refused-without-a-deprecation-cycle).

### Refused: crafted archives in `unpack` ([#786](https://github.com/schubydoo/scratchsmith/pull/786))

Before, a crafted archive made `unpack` show other files than the ones Docker or containerd run. `unpack` now refuses such an archive with exit `1`:

- metadata that image tools read as another image, such as a second `index.json` or a `manifest.json` that disagrees
- tar entries that runtimes read another way, such as a PAX field (an extra entry field) that is given twice or empty, or unusual modes
- whiteouts (deletion markers) or entries that runtimes place another way, such as a path beneath a lower layer's symlink
- archives past fixed limits, such as more than 500 layers

Archives that Docker, BuildKit, skopeo or `pack --oci-archive` write are not refused.

A hard link now takes its mode as Docker sets it. In the `unpack` report, `stripped_setid` (the files whose setuid bit was removed) now lists every name of such a file. See [Deprecations](https://schubydoo.github.io/scratchsmith/deprecations/#refused-without-a-deprecation-cycle).

### Refused: `--upx` with `--scan-fail-on` for a Go program ([#750](https://github.com/schubydoo/scratchsmith/pull/750))

A Go program stores its module list inside the binary, and UPX compression hides that list from grype. So a `--scan-fail-on` gate on such a pack never checked those modules. `pack` and `pack go` now refuse the pair for a Go program, with exit `2`. If you hit this, drop `--upx`, or run the gate on a pack without it.

## Performance

### `--packages report` reads less from dpkg ([#759](https://github.com/schubydoo/scratchsmith/pull/759))

When the pack writes no package records, as with `--packages report`, scratchsmith no longer reads each package's full dpkg record. It asks dpkg only which package owns each file, and its version.

## Deprecated

### A source named by a tag in `index --sign` ([#786](https://github.com/schubydoo/scratchsmith/pull/786))

`index --sign` now warns for each source named by a tag, such as `ghcr.io/owner/app:1.0-amd64`. A tag can move after your push, so the signed index can name an image you did not push. Name each source by its digest instead, such as the `signed` value that `pack --push --sign --format json` reports. See [Deprecations](https://schubydoo.github.io/scratchsmith/deprecations/#deprecated-input-shapes).

### A `--smoke` run that exits 125, or follows a library-version warning ([#786](https://github.com/schubydoo/scratchsmith/pull/786))

`--smoke` still passes these two runs, but now prints a deprecation warning, and 3.0 will fail the pack:

- The run exits with code 125. If Docker, podman or nerdctl cannot run the image, they exit with this code.
- The pack warned that a file in the image needs a library version that the image does not have.

If you see either warning, fix the image or the engine before you move to 3.0. See [Deprecations](https://schubydoo.github.io/scratchsmith/deprecations/#deprecated-input-shapes).

### `--upx` with `--sbom` or `--scan` ([#750](https://github.com/schubydoo/scratchsmith/pull/750))

`--upx` (or `upx = true`) with `--sbom`, `--scan` or `--scan-fail-on` now prints a deprecation warning. syft and grype read the compressed program, so they can miss what it was built from. For a Go program with `--scan-fail-on`, the pack is now refused instead (see Security). If you need an SBOM or a scan, pack without `--upx`.

### An empty or blank uid in `--user` or the `user` key ([#786](https://github.com/schubydoo/scratchsmith/pull/786))

An empty uid now prints a deprecation warning, for example `--user ""` or `--user :1000`. A uid of only whitespace, such as `--user " "`, also prints it. The container runtime runs an empty uid as root, so it also gets the root warning. If you use one of these, write a uid such as `65532`, or leave `user` out for the non-root default. See [Deprecations](https://schubydoo.github.io/scratchsmith/deprecations/#deprecated-input-shapes).
