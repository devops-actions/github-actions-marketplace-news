---
title: Scratchsmith
date: 2026-12-29 23:59:17 +00:00
tags:
  - schubydoo
  - GitHub Actions
draft: false
repo: https://github.com/schubydoo/scratchsmith
marketplace: https://github.com/marketplace/actions/scratchsmith
version: v2.9.4
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Scratchsmith is a tool that packages compiled Linux programs into small container images with no Dockerfile, ensuring they run as a non-root user. It automates tasks such as writing an SBOM (Software Bill of Materials) and scanning the image for known vulnerabilities. The action simplifies packaging complex binaries without requiring a full Dockerfile, making it suitable for environments where Docker or podman are not available.
---


Version updated for **https://github.com/schubydoo/scratchsmith** to version **v2.9.4**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/scratchsmith) to find the latest changes.

## Action Summary

Scratchsmith is a tool that packages compiled Linux programs into small container images with no Dockerfile, ensuring they run as a non-root user. It automates tasks such as writing an SBOM (Software Bill of Materials) and scanning the image for known vulnerabilities. The action simplifies packaging complex binaries without requiring a full Dockerfile, making it suitable for environments where Docker or podman are not available.

## What's Changed

## Fixes

### Judge rare cases of an added link as the kernel does ([#1336](https://github.com/schubydoo/scratchsmith/pull/1336))

A link that `--symlinks` keeps and that needs more than 40 links in one lookup now always gets the warning that it will dangle, and one that needs exactly 40 no longer does. With `skip-unsafe`, two entries can have one place in the image, one of them through a linked directory. Then `pack` could leave out another link that goes through that place and works. It now keeps that link, so a gate on the content of the image, such as `--scan-fail-on`, can give another result.

### Take an `--include` library and `$LIB` that fit the program ([#1338](https://github.com/schubydoo/scratchsmith/pull/1338))

For an `--include` name in a search path directory with `:` in its name, `pack` and `graph` took a copy for any CPU. They now go on to a copy that fits, as they do for the other libraries. The value of `$LIB` now also comes from a libc with the byte order and ARM float type of the program. If a library is then missing or refused, the picks of 2.9.3 stay, with a warning. The image can hold another copy, so `--scan-fail-on`, `--max-size`, `--deny` or `--require` can give another result, and a copy whose soname has a `..` part fails the pack.

### `--init` takes back only its own files ([#1335](https://github.com/schubydoo/scratchsmith/pull/1335))

If the loader and libraries of a dynamic tini do not fit in the image, `pack` removes them again. When it staged in the `--output` directory itself, it also removed a file that another process had put there in that short time. It now removes only what it made.

### The `--init` warning names the path of the other file ([#1335](https://github.com/schubydoo/scratchsmith/pull/1335))

With a dynamic tini, `pack` warns if the image has another file with the name of one of tini's libraries. The warning now also gives the path of that file. If the image already has all that tini loads, it no longer says that `pack` did not add the files.

### `install.sh` and the Action name a mirror from `cosign initialize` ([#1335](https://github.com/schubydoo/scratchsmith/pull/1335))

With a Sigstore mirror from `cosign initialize --mirror` that does not work, or that serves another Sigstore, the signature check of a good release fails. `install.sh` and the GitHub Action now name the file that sets the mirror, and say how to leave it out. The check itself is the same.

### Name the missing library when `pack` keeps a copy that the loader skips ([#1338](https://github.com/schubydoo/scratchsmith/pull/1338))

If a program misses a library with the copies that the loader takes, `pack` and `graph` keep the copies of an older release and warn. The warning now names the missing library, or the file that Scratchsmith refuses and why. It lists at most 16 copies and says how many more there are.

### Limit how much one kind of warning prints ([#1338](https://github.com/schubydoo/scratchsmith/pull/1338))

Files with very many or very long entries could make `pack` and `graph` print hundreds of megabytes of warnings. Now stderr gets about 256 KiB of the lines about one thing, such as libraries of another architecture, and one more line says how many are left out. The warnings of a normal program do not change. In `graph --format json`, the fields `warnings` and `notes` still hold all of their own lines. No field of the `pack` report holds the lines that are left out.

### The musl warning about a path that is too long gives the length that fits ([#1335](https://github.com/schubydoo/scratchsmith/pull/1335))

If the path of a musl program is too long for its `$ORIGIN`, `pack` and `graph` advise an absolute directory. musl skips that one too if it is too long. The warning now gives the most bytes that it can have.

### Warn about two libraries that the loader takes for one name ([#1338](https://github.com/schubydoo/scratchsmith/pull/1338))

The loader reads the numbers in a library name by their value, so `lib1.so` and `lib01.so` are one name in `/etc/ld.so.cache`. If that cache lists both and they are different files, a program could get the wrong one with no warning. `pack` now warns and names them.

### Do not copy `libresolv` twice with glibc before 2.34 ([#1336](https://github.com/schubydoo/scratchsmith/pull/1336))

On a host with such a glibc, or with a `--sysroot` root that has one, such as Ubuntu 18.04 or Amazon Linux 2, the image of a program that needs `libresolv` held that library twice, for example as `libresolv-2.27.so` and as `libresolv.so.2`. Now the second one is a link to the first. The image is about 100 KB smaller, and the size report and `--max-size` count the library once. So the digest of such an image changes.

### Write a very deep tree to `--output` faster ([#1336](https://github.com/schubydoo/scratchsmith/pull/1336))

With `--no-build --output`, `pack` opened each directory again from the top, part by part, so the work grew with the square of the depth. An added file 1,400 directories deep took 3 million calls that open a file or directory, and now takes about 18,000. This needs Linux 5.6 or later. The files that `pack` writes and its warnings do not change.

### `pack` warns of a second copy that comes from a hard link ([#1335](https://github.com/schubydoo/scratchsmith/pull/1335))

If an `--add-binary` library is a hard link to a library that the image already has, the loader takes both for one file on the host, but the image gets two. `pack` now warns if a program can load both, as it does for a path through a link. The warning gives the `SRC` and the `DST` for one copy.

### Warn if one library replaces another in the image ([#1336](https://github.com/schubydoo/scratchsmith/pull/1336))

With `--sysroot`, a library outside the root and one in it can have the same path in the image, which holds only one of them. If the two differ, `pack` now names the library that is not in the image and the one that replaced it. Before, it warned only about a program that loads the wrong library, and gave a reason that did not fit. That warning now gives the right one. What the image holds does not change.

### `unpack` shows the first error if its cleanup fails too ([#1335](https://github.com/schubydoo/scratchsmith/pull/1335))

If `unpack` could not make the directory of a whiteout, and then could not undo its own changes there, it showed only the second error. It now shows the first one, which is the cause, and then the other. If a file of a lower layer kept a temporary name, the message gives that name. The exit code is the same.

### Fail if an I/O error hides a package database that you asked for ([#1338](https://github.com/schubydoo/scratchsmith/pull/1338))

If the disk or a network share gave an error for a package database, `pack` could take it for missing, for example a dpkg database beside an rpm one. With an explicit `--packages image`, or `--packages sbom` with `--sbom` or `--scan`, it then exited `0` with packages missing. It now exits `1` and names the path. Without the explicit option, it only warns.

### Warn if a search path cannot be read ([#1338](https://github.com/schubydoo/scratchsmith/pull/1338))

If the disk or a network share gave an error for a path, `pack` and `graph` took the file for missing and did not say so. The image could then lack a file or hold another copy. Now they print a warning with the path and the error, once for each kind of error. The exit code of `graph` does not change.

## Security

### Fail the scan gate if an I/O error can hide a Nix database ([#1338](https://github.com/schubydoo/scratchsmith/pull/1338))

With `--scan-fail-on`, `pack` now, as a security exception, exits `1` if an I/O error can hide a Nix database of the image. Through 2.9.3, it exited `0`, and the scan could miss the packages of that database. With `--scan` and no gate, it only warns. See [Security changes](https://schubydoo.github.io/scratchsmith/latest/security-changes/#nix-database-that-an-io-error-can-hide).
