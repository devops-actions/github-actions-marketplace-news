---
title: Scratchsmith
date: 2027-01-01 17:27:02 +00:00
tags:
  - schubydoo
  - GitHub Actions
draft: false
repo: https://github.com/schubydoo/scratchsmith
marketplace: https://github.com/marketplace/actions/scratchsmith
version: v2.10.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Scratchsmith is an action that creates a small OCI container image containing a compiled Linux program and its dependencies without using Dockerfiles. It automates tasks such as packaging applications into lightweight images, generating Software Bill of Materials (SBOMs), scanning for vulnerabilities, and signing the pushed images. The action supports both amd64 and arm64 architectures and can be installed on systems with Docker or podman engines.
---


Version updated for **https://github.com/schubydoo/scratchsmith** to version **v2.10.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/scratchsmith) to find the latest changes.

## Action Summary

Scratchsmith is an action that creates a small OCI container image containing a compiled Linux program and its dependencies without using Dockerfiles. It automates tasks such as packaging applications into lightweight images, generating Software Bill of Materials (SBOMs), scanning for vulnerabilities, and signing the pushed images. The action supports both amd64 and arm64 architectures and can be installed on systems with Docker or podman engines.

## What's Changed

## Features

### The GitHub Action warns about a file name pattern in `args` ([#1366](https://github.com/schubydoo/scratchsmith/pull/1366))

If a `*`, `?` or `[...]` in the `args` input expands to file names on the runner, the Action now prints a warning. `pack` gets the same arguments as before.

### Warnings for more files and layer entries that 3.0 refuses ([#1373](https://github.com/schubydoo/scratchsmith/pull/1373))

`pack`, `graph` and `unpack` now name 3.0 for more inputs that it refuses, with the same exit code as before. Up to 2.9.5, a library, an `--add-binary` file or a tini of `--init` that does not fit the byte order or ARM float type of the program gave no warning, or only one that says that Scratchsmith keeps the copy. A needed name that ends in `/` and a layer entry of an unknown tar type gave a warning that did not name 3.0.

### A scan gate warns if a package database was not read ([#1372](https://github.com/schubydoo/scratchsmith/pull/1372))

With `--scan-fail-on` or another severity limit, `pack` now prints a deprecation warning in three more cases in which the scan can miss the packages. An I/O error hides the package database, the only one is behind a link out of the `--sysroot` root that gave no such warning before, such as one through another link, or `pack` read only the rpm one of two databases and `rpm` names no package, not even for the C library. The exit code does not change.

### `pack github` takes more signer patterns if cosign was built with a release of Go from 1.26.0 on ([#1371](https://github.com/schubydoo/scratchsmith/pull/1371))

`--asset-certificate-identity-regexp` now takes a pattern such as `^([Bb]c|B)$`, with one letter in both cases in an alternative, if `cosign version --json` names such a release. With any other cosign, or none, such a pattern still exits `2` before the download, because an older Go may match another identity with it.

### Warnings for a program that may not start through its loader path ([#1375](https://github.com/schubydoo/scratchsmith/pull/1375))

`pack` and `graph` now warn of a loader path with no NUL byte at its end, of a relative one that is not UTF-8, and of one that leads to a file that names a loader itself, so that is probably no loader. `pack` checks a tini of `--init` and an `--add-binary` file too. Up to 2.9.5, only a path that ends in `/` or `/.` with `--sysroot` gave a warning, and it did not name 3.0. The image and the exit code do not change.

### `pack --scan` warns if a limit of grype's own passes a file that grype could not read ([#1372](https://github.com/schubydoo/scratchsmith/pull/1372))

If grype reports a `fail-on-severity` of its own configuration, such as one in `GRYPE_FAIL_ON_SEVERITY`, and the scan can miss a part of the image, such as a file that grype could not unpack or copy, `pack` now prints a deprecation warning. The exit code and the warning in the report do not change.

### Warn when an `https` registry leads to plain `http` ([#1367](https://github.com/schubydoo/scratchsmith/pull/1367))

`pack --push`, `index` and `verify` now print a warning if a registry with `https` names a plain `http` address for an upload, or if a read by digest is redirected to one. They still use that address, with the same exit code.

### `pack` warns about a relative `--workdir` ([#1370](https://github.com/schubydoo/scratchsmith/pull/1370))

`pack` with a relative path in `--workdir` or the `workdir` key, such as `--workdir data`, now prints one deprecation warning to standard error. Many container runtimes do not start such an image. The image and the exit code do not change.

### A warning that names the 3.0 limit for a silent registry ([#1374](https://github.com/schubydoo/scratchsmith/pull/1374))

If a registry request of `--push`, `index` or `verify` moves no data in either direction for 30 minutes, a new warning says that 3.0 ends such a request with exit code 1. It comes beside the warnings that a silent registry already gives. The command still goes on waiting, with the same exit code.

### `verify` warns about an exit code that changes in 3.0 ([#1369](https://github.com/schubydoo/scratchsmith/pull/1369))

When `verify` refuses an empty `--certificate-identity` or `--certificate-oidc-issuer`, or a pattern with an unmatched `)`, with exit code `1`, it now prints a warning first. The exit code does not change. With `--sbom`, another error can come first, and then there is no warning.

## Fixes

### `unpack` reads the AWS Lambda base images ([#1376](https://github.com/schubydoo/scratchsmith/pull/1376))

The layers of these images, such as `public.ecr.aws/lambda/python:3.12`, have a directory entry with an empty name, which stands for the root of the image. `unpack` exited `1` with `its name is empty`, and now reads the entry as `./`, as Docker and podman do. An empty name still exits `1` on any other entry, after an empty GNU long name, or beside `./` or a second empty name in the same layer.

## Security

### `unpack` refuses a layer that deletes or replaces a lower directory and then makes it again ([#1377](https://github.com/schubydoo/scratchsmith/pull/1377))

If a layer deletes a lower directory that is not empty, or replaces it with a file, link or device, and a later entry makes it a directory again, overlay storage can show the lower files and other runtimes leave them out. `unpack` now, as a security exception, exits `1` and names the entry. Through 2.9.5, it refused only an entry at or beneath the path that the whiteout names. For the other layers it exited `0` without those files, sometimes with a warning. See [Security changes](https://schubydoo.github.io/scratchsmith/latest/security-changes/#a-whiteout-or-entry-that-runtimes-place-differently).

## Deprecated

### A file name pattern in the `args` input of the GitHub Action ([#1366](https://github.com/schubydoo/scratchsmith/pull/1366))

The Action expands a `*`, `?` or `[...]` in `args` to the files that match on the runner. In 3.0, it passes the pattern to `pack` as written. Write the file names themselves. See [Deprecations](https://schubydoo.github.io/scratchsmith/latest/deprecations/#deprecated-input-shapes).

### A scan gate when a package database was not read ([#1372](https://github.com/schubydoo/scratchsmith/pull/1372))

3.0 fails a pack with a scan gate if an I/O error hides the package database, or if the only one is behind a link out of the `--sysroot` root. Up to 2.9.5, `pack` warned only about some of these links. 3.0 also fails if a dpkg database is not read beside an rpm one and `rpm` names no package, not even for the C library. Fix the cause that the warning names, or set `--packages report`. See [Deprecations](https://schubydoo.github.io/scratchsmith/latest/deprecations/#gate-without-package-records).

### A file that does not fit the program, and an unknown tar type ([#1373](https://github.com/schubydoo/scratchsmith/pull/1373))

3.0 refuses [a library of another byte order or ARM float type](https://schubydoo.github.io/scratchsmith/latest/deprecations/#library-of-another-byte-order) than the program. It also refuses a program from `--add-binary` or a tini from `--init` of another byte order or, if it and the program are dynamic, of the other float type. With `--sysroot`, it also refuses [a needed name that ends in `/` after a file](https://schubydoo.github.io/scratchsmith/latest/deprecations/#needed-name-that-ends-in-a-slash). `unpack` refuses an image with [a layer entry of tar type `7` or of an unknown type](https://schubydoo.github.io/scratchsmith/latest/deprecations/#layer-entry-of-an-unknown-type). Each warning says what to change.

### A loader path that the kernel cannot use ([#1375](https://github.com/schubydoo/scratchsmith/pull/1375))

3.0 refuses a program, or a tini from `--init`, with [a loader path that the kernel cannot use](https://schubydoo.github.io/scratchsmith/latest/deprecations/#loader-path-that-the-kernel-cannot-use). That is a path with no NUL byte at its end, a relative one that is not UTF-8 (it works only if the image has that loader), or, with `--sysroot`, one that ends in `/` or `/.`. Link the program with the absolute path of its loader. This also applies to an image that starts the loader itself.

### A limit of grype's own when grype could not read a file of the image ([#1372](https://github.com/schubydoo/scratchsmith/pull/1372))

3.0 fails such a pack, as `--scan-fail-on` does already, also if an entry that grype can read as its configuration came into the directory of the pack during the scan. It counts a limit such as one in `GRYPE_FAIL_ON_SEVERITY`, in a file named in `GRYPE_CONFIG`, or in `~/.grype.yaml`, if grype reports it. Fix the cause that the warning names, such as a `TMPDIR` with too little room. A damaged archive still only warns, and so does a failed update of grype's database if grype can go on without it. See [Deprecations](https://schubydoo.github.io/scratchsmith/latest/deprecations/#own-limit-missed-file).

### An `https` registry that leads an upload or a read by digest to plain `http` ([#1367](https://github.com/schubydoo/scratchsmith/pull/1367))

3.0 will refuse a plain `http` address that a registry with `https` names for an upload, and a redirect of a read by digest to one. Until then, each case prints one warning. Make the registry, or the proxy before it, name `https` addresses. See [Deprecations](https://schubydoo.github.io/scratchsmith/latest/deprecations/#https-registry-http-address).

### A relative path in `--workdir` or the `workdir` key ([#1370](https://github.com/schubydoo/scratchsmith/pull/1370))

3.0 will refuse a relative working directory, such as `--workdir data`. Write an absolute path, such as `/data`. An empty value stays accepted. See [Deprecations](https://schubydoo.github.io/scratchsmith/latest/deprecations/#relative-workdir).

### A registry request that moves no data for 30 minutes ([#1374](https://github.com/schubydoo/scratchsmith/pull/1374))

`--push`, `index` and `verify` can wait without end for a registry that goes silent. In 3.0, a request for which scratchsmith sees no data move in either direction for 30 minutes ends, and the command exits 1. The time starts again when the system takes more of an upload, or when a part of the answer comes. See [Deprecations](https://schubydoo.github.io/scratchsmith/latest/deprecations/#stalled-registry-request).

### Exit code `1` of `verify` for an empty or invalid signer ([#1369](https://github.com/schubydoo/scratchsmith/pull/1369))

In 3.0, `verify` exits `2`, not `1`, if `--certificate-identity` or `--certificate-oidc-issuer` is empty, or if the `--certificate-identity-regexp` pattern has an unmatched `)`. A pattern that only cosign refuses still exits `1`. If a script reads the exit code, let it also take `2` as a failure. See [Deprecations](https://schubydoo.github.io/scratchsmith/latest/deprecations/#an-exit-code-that-changes-in-30).
