---
title: GitGalaxy Scanner
date: 2027-01-01 10:43:05 +00:00
tags:
  - squid-protocol
  - GitHub Actions
draft: false
repo: https://github.com/squid-protocol/gitgalaxy
marketplace: https://github.com/marketplace/actions/gitgalaxy-scanner
version: v2.14.2
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  GitGalaxy is a code analysis tool that scans repositories without building them, generating architecture briefs and SQLite knowledge graphs. It automates tasks such as understanding unfamiliar codebases and providing insights for AI agents or development teams. Key capabilities include analyzing languages down to function level, creating SARIF findings and SBOMs, and running locally with no dependencies.
---


Version updated for **https://github.com/squid-protocol/gitgalaxy** to version **v2.14.2**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/gitgalaxy-scanner) to find the latest changes.

## Action Summary

GitGalaxy is a code analysis tool that scans repositories without building them, generating architecture briefs and SQLite knowledge graphs. It automates tasks such as understanding unfamiliar codebases and providing insights for AI agents or development teams. Key capabilities include analyzing languages down to function level, creating SARIF findings and SBOMs, and running locally with no dependencies.

## What's Changed

> **Corrected December 31, 2026.** The test counts first published here listed many secrets twice, in upper and lower case (791 planted, with 667, 544 and 5 readable). The table now counts each secret once. The title was too strong, and the list of what can still get through now includes passwords written in sentences.

**In short**
- **Security: upgrade.** GitGalaxy v2.14.1 and earlier could write passwords, tokens and keys from the scanned code into their reports, databases and scan log. v2.14.1 fixed only part of this.
- **Delete the reports and databases older versions made.** Upgrading does not clean them.
- **If a report with a real secret left your machine, replace that secret first.** Then delete the report.
- **A build that passed may now fail.** A password with an unescaped `/` in an address now counts as a secret.

`pip install --upgrade gitgalaxy` gets this release.

### What was wrong

GitGalaxy reads a repository and writes reports about it. Some of those reports quote the code: a comment above a function, an import line, a value in a COBOL program. If the quoted text held a secret, the report did too.

v2.14.1 replaced secrets only where a check had reported one, and its release page first claimed more than that. After that release we asked six test agents, and then a model from another vendor, to get secrets past it. They found many more ways to leak one.

### What we did

The scan now collects the secrets in each file, then replaces them in everything it writes. It also recognizes many more ways to write a password, token or key.

We planted 522 made-up secrets, across dozens of languages and settings formats, and counted how many could be read in the output.

| Output | v2.14.0 | v2.14.1 | v2.14.2 |
|---|---:|---:|---:|
| `_master.db` | 368 | 355 | 4 |
| `_audit.json` | 204 | 200 | 3 |
| `_sarif.json` | 186 | 20 | 0 |
| `_graph.sqlite` | 170 | 152 | 1 |
| `_llm.md`, the architecture brief | 36 | 36 | 0 |
| `_sbom.json` | 22 | 22 | 1 |
| Scan log | 12 | 9 | 1 |
| **In any output** | **451** | **385** | **5** |

We used these same cases to build the fix, so expect it to do worse on secrets it has never seen. Gitleaks and detect-secrets, two separate secret scanners, find nothing in the v2.14.2 output.

### What to do

1. Upgrade.
2. Think about where reports went: CI artifacts, code-scanning uploads, a chat with an AI assistant. Replace any real secret that was in one.
3. Delete old reports, and old `_master.db` and `_graph.sqlite` files. Scanning again into the same folder is not enough. v2.14.2 warns when it finds a database an older version made.

### What can still get through

- A password, token or key written in a sentence, such as `the password is ...` in a comment. It can reach the architecture brief and both databases. We are working on this for the next release.
- A password with nothing near it that says so, such as a bare value passed to a `CALL`.
- A folder or file whose name is a password.
- A password that could be a name in the code, such as `Harbor9Kite`, if a function, file or import also has that name. It is still hidden in comments and other text.
- Files the COBOL translator writes. They hold the program's own literals, and it now warns when it finds a secret among them.
- Log lines that `gitgalaxy logs search` saves to its results file.

A hidden secret is not always a reported one. `check secrets` and `scan --fail-on-secrets` can pass on a plain password that the reports hide, such as `smtp_password = "..."`. Use a dedicated secret scanner to find what you need to replace.

GitGalaxy can also hide text that only looks like a secret. This was rare in the real projects we tried. [Known limits](https://gitgalaxy.io/docs/accuracy/known-limits/) has more on most of these.

### Other changes

- `[REDACTED]#1` and `[REDACTED]#2` are two different secrets. The same number in one scan means the same secret. If a tool compares SARIF results by their message text, old findings will look new once.
- `change`, `evolution`, `check apis` and `logs pii` hide secrets too. `logs pii` also masks card numbers written in groups and American Express numbers.
- The COBOL translator refuses a `--galaxy-db` with hidden values, because it needs the true ones. Let it make its own scan.
- Stopping a scan of a zip file now removes the unpacked code.
- More writes count as `state_mutation` in Nim, and Nim functions whose header runs over several lines are read in full (#11125, #12698). More login checks are found in ABAP, Apex, Groovy and JCL (#12593), and m4 files are read with their strings set aside (#9640).
- Explicit type conversions are counted in more forms in Go, PHP, Ruby, Kotlin and Swift (#12203), and seven more keyword families are read in Easytrieve (#12599).
- More user interface code is recognized in Go, PHP, C#, Ruby and Kotlin (#12701).
- In JCL, a `SYSOUT` or temporary output is no longer treated as a named file (#12697).
- Scans use about 7% to 12% more processor time.

The evidence levels for COBOL to Java were last measured today, at commit `debef0be9ab2`. They were not measured again for this release.

Changes in full: [v2.14.1...v2.14.2](https://github.com/squid-protocol/gitgalaxy/compare/v2.14.1...v2.14.2)

