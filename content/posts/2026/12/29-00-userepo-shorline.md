---
title: Shorline PQC scan
date: 2026-12-29 00:45:28 +00:00
tags:
  - userepo
  - GitHub Actions
draft: false
repo: https://github.com/userepo/shorline
marketplace: https://github.com/marketplace/actions/shorline-pqc-scan
version: v0.3.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The Shorline action is designed to scan Java code and Maven/Gradle build files for quantum-vulnerable cryptography. It identifies vulnerable algorithms (like MD5) and lists the cryptographic libraries used in projects. The action outputs CycloneDX CBOMs and supports various options for filtering, output formats, and error handling.
---


Version updated for **https://github.com/userepo/shorline** to version **v0.3.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/shorline-pqc-scan) to find the latest changes.

## Action Summary

The Shorline action is designed to scan Java code and Maven/Gradle build files for quantum-vulnerable cryptography. It identifies vulnerable algorithms (like MD5) and lists the cryptographic libraries used in projects. The action outputs CycloneDX CBOMs and supports various options for filtering, output formats, and error handling.

## What's Changed

Shorline 0.3.0 finds quantum-vulnerable cryptography in Java code, lists the crypto libraries that Maven and Gradle builds declare, and writes a CycloneDX CBOM and a SARIF file.

## What changed

- **Constants of other files:** a call given a constant that another scanned file declares, such as `Signature.getInstance(Algorithms.SEAL)`, was `unknown`. Shorline now reads the constant: a `static final String`, or a field of an interface, named with its class, through a static import, or inherited. The same goes for TLS versions, and for the names of keys and curves. A file that `--exclude` leaves out still gives its constants.
- **Callers in the same file:** a call given a parameter, such as `MessageDigest.getInstance(name)` in a method `hash(String name)`, was `unknown`. Shorline now reads the names that the file's own calls of `hash` pass. The same goes for constructors, for the constants of an enum, and for a field that a constructor or a setter fills. In a `private` method or constructor, or an enum's constructor, whose every use can be read, these are plain findings. In any other, code elsewhere can pass another name, so each is a default.
- **Enums of the same file:** a call given a name through an enum, such as `MessageDigest.getInstance(suite.digest())`, was `unknown`. Shorline now reads a field or a method of an enum that the file declares, and `name()`, for each constant the variable can hold. That is every constant for a parameter or a field that other code can set, or for what a method returns, and otherwise only those the file gives it, as with `Suite.NEW.digest()`. An enum with a constant that has a body of its own gives only `name()`.
- **Tables in the same file:** a call given a name from an array, a list, a set or a map, as in `for (String name : List.of("RSA", "EC"))` or `ALGORITHMS.get(id)`, was `unknown`. Shorline now reads every name in a table that the file writes out. A lookup whose index or key the code fixes, such as `NAMES[0]`, stays `unknown`. The names are defaults where other code can change the table.
- **Methods that return a name:** a `static`, `private` or `final` method of the file that returns its parameter now gives the name that the call passes, as in `MessageDigest.getInstance(orDefault("MD5"))`. A method of a class that extends another does not: the call stays `unknown`.
- **Gates and baselines:** a call that now has a name that alerts can fail a build with `--fail-on` that passed before, also when the name is a default. To a baseline from 0.2 it is a new use. Look at what the gate reports, then write the baseline again.
- **Wrong names in nested classes:** in a class nested in another, a name could mean a constant, or a class, that the inner class inherits. Shorline read the one the outer class declares, which could be the wrong algorithm. Where the two differ, the algorithm is now `unknown`.
- **Library:** `Scan` has two new fields, `declarations` and `sought`. Collect the first in a `DeclarationIndex` and pass it to `Analyzer::rescan` to read the constants of other files. `Analyzer::declarations` reads those of a file that is not scanned.

## Downloads

| System | Archive |
|---|---|
| Linux, x86-64 | `shorline-0.3.0-x86_64-unknown-linux-musl.tar.gz` |
| Linux, ARM64 | `shorline-0.3.0-aarch64-unknown-linux-musl.tar.gz` |
| macOS, Apple silicon | `shorline-0.3.0-aarch64-apple-darwin.tar.gz` |
| Windows, x86-64 | `shorline-0.3.0-x86_64-pc-windows-msvc.zip` |

The Linux programs are static and run on any distribution.

The programs themselves are not signed. macOS may refuse to start one downloaded with a browser: allow it under System Settings > Privacy & Security, or run `xattr -d com.apple.quarantine shorline` in its directory. Windows may warn before its first start.

Each archive has a build attestation, a signed record of the workflow and the tag it was built from. To check it with the GitHub CLI:

```
gh attestation verify <archive> --repo userepo/shorline --signer-workflow userepo/shorline/.github/workflows/release.yml --source-ref refs/tags/v0.3.0
```

SHA-256 checksums, also in `SHA256SUMS`:

```
028f78b956bda4cfe50d7c8bcfe9f5fe2cff20c55733e381511a158e6c499af1  shorline-0.3.0-aarch64-apple-darwin.tar.gz
ec466e540e1fc1a96b9b17fdf4820a6edf4d107d494b9bd78b6c4b7e9ae9e317  shorline-0.3.0-aarch64-unknown-linux-musl.tar.gz
97d8d0bdf31481aedef26869c7f70d3786947edfb4a67c3565d3686deaa8970d  shorline-0.3.0-x86_64-pc-windows-msvc.zip
5396e9c39238472bfb5d20fe7964be8c12d8e7c1abf00ad201cc18c3219b6cf4  shorline-0.3.0-x86_64-unknown-linux-musl.tar.gz
```

