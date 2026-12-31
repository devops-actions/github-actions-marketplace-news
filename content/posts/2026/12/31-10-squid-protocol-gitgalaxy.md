---
title: GitGalaxy Scanner
date: 2026-12-31 10:31:05 +00:00
tags:
  - squid-protocol
  - GitHub Actions
draft: false
repo: https://github.com/squid-protocol/gitgalaxy
marketplace: https://github.com/marketplace/actions/gitgalaxy-scanner
version: v2.14.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This GitHub Action, GitGalaxy, automates the process of scanning a repository without building it. It generates an architecture brief, SQLite knowledge graph, SARIF findings for CI, and SBOM (software bill of materials) of its dependencies, providing valuable insights to developers or AI agents. The action runs locally without any dependencies, is free for noncommercial use, and can be used in various contexts such as development planning, code review, and continuous integration.
---


Version updated for **https://github.com/squid-protocol/gitgalaxy** to version **v2.14.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/gitgalaxy-scanner) to find the latest changes.

## Action Summary

This GitHub Action, GitGalaxy, automates the process of scanning a repository without building it. It generates an architecture brief, SQLite knowledge graph, SARIF findings for CI, and SBOM (software bill of materials) of its dependencies, providing valuable insights to developers or AI agents. The action runs locally without any dependencies, is free for noncommercial use, and can be used in various contexts such as development planning, code review, and continuous integration.

## What's Changed

**In short**
- **Breaking: the installed commands are now one command, `gitgalaxy`.** `galaxyscope` is `gitgalaxy scan`, and the other 18 commands moved too. The old names are gone, so scripts and CI jobs that call them fail until you change them. The `--max-risk-exposure` gate is gone too. To wait, pin `gitgalaxy==2.13.0`.
- **Rescan before you compare results with an older version.** Keyword rules changed in most languages, so counts moved. Archetype labels changed as well.
- **The keyword rules find more (the vocabulary depth program).** On test cases kept sealed until the rules were fixed, the share found rose from 51% to 84%.
- **More of the Java we generate from COBOL uses ordinary Java values.** They now hold 86.6% of the COBOL variables we count, up from 76% on December 25. Most of that rise is variables no statement names. Without those, it went from 82.0% to 85.5%.
- **More IBM assembler (HLASM) can be translated and tested.** The translator reads 96 operation codes, up from 21, and a new test harness builds inputs from the assembler's own record layouts.
- **43 of 158 mainframe programs have our strongest test evidence, level L5,** up from 10. At L5 we plant bugs in the generated Java, and each one the tests miss has a written reason.

`pip install --upgrade gitgalaxy` gets this release. PyPI has no 2.12.x, so if you are coming from 2.11.0, read the [v2.12.0](https://github.com/squid-protocol/gitgalaxy/releases/tag/v2.12.0) and [v2.13.0](https://github.com/squid-protocol/gitgalaxy/releases/tag/v2.13.0) notes too. GitGalaxy is free for noncommercial use under the PolyForm Noncommercial License 1.0.0. Companies need a commercial license.

This release covers 24 days (Dec 6 to Dec 30). Most of the work was done by a fleet of Claude agents. Each picks up an issue and opens a pull request, and most are merged after CI passes and a separate Claude session reviews them. A person does not read each one. The project's owner sets the policy, settles open questions and decides what ships.

### Upgrading

**Change your command names** (#12084). The rename itself changes no flags, output formats or exit codes. `galaxyscope . --sarif-only` becomes `gitgalaxy scan . --sarif-only`.

| v2.13.0 | v2.14.0 |
|---|---|
| `galaxyscope`, `blast` | `gitgalaxy scan` |
| `gitgalaxy libsurface` | `gitgalaxy libraries` |
| `vault-sentinel` | `gitgalaxy check secrets` |
| `xray-inspector` | `gitgalaxy check binaries` |
| `import-policy-gate` | `gitgalaxy check imports` |
| `api-network-map` | `gitgalaxy check apis` |
| `pii-leak-hunter` | `gitgalaxy logs pii` |
| `terabyte-log-scanner` | `gitgalaxy logs search` |
| `cobol-to-java` | `gitgalaxy cobol to-java` |
| `cobol-refractor` | `gitgalaxy cobol refractor` |
| `batch-test-harness` | `gitgalaxy cobol test-batch` |
| the eight other `cobol-<name>` commands | `gitgalaxy cobol <name>` |

The `.galaxyscope.yaml` file, `galaxyscope:ignore` comments, and all database and JSON keys keep their names. The brief no longer uses the old "Risk Exposure" names. The Python path `gitgalaxy.tools.terabyte_log_scanning` is now `gitgalaxy.tools.log_scanning`.

**If you use our GitHub Action or GitLab template,** the default still installs 2.11.0 with the old names, so change nothing. If you set `version: 2.14.0`, set the tool as well: `tool: scan` in this release's GitHub Action, or `tool: gitgalaxy scan` in GitLab. Other tools follow the table, such as `check secrets` in the Action and `gitgalaxy check secrets` in GitLab.

**Other changes that can affect you**

- **The `--max-risk-exposure` gate is gone.** It failed a build on a file's highest surface score. Those scores measure what the code contains, and [our own tests](https://github.com/squid-protocol/gitgalaxy/issues/2991) found they do not predict risk. Remove the flag from your commands and `max-risk-exposure` from `.galaxyscope.yaml`: a scan that still has either one stops with an error. `--fail-on-secrets` and `--max-systemic-threat` still work.
- **The dead-code score** (`risk_dead_code`) now comes from functions that are not public and that nothing in the repository refers to. It used to come from commented-out code (#3266).
- **A default scan no longer writes the 3D viewer's file.** Add `--emit-gpu` to get `<name>_gpu.json` (#11655).
- **If v2.13.0 scanned your JavaScript or TypeScript, rescan it.** A file that ran past the 60-second limit was left out of the results (#11020).
- **Archetype labels changed** (#11037). An archetype is the group a function, file or repository falls into by its shape. The models were retrained on 766 repositories.
- **The default Java from `port_runner` changed.** Besides the typed fields below, it uses Spring beans, reaches files and databases through interfaces (#11208), and folds single-use paragraphs into their caller (#11799).
- Python 3.11 is still the minimum, and the install still has no required dependencies.

<details>
<summary>Counts and ratios that changed</summary>

- **Moved from one keyword family to another (#12484).** Loop jumps such as `break` leave `branch`. A script's plain exit moves from `panics_and_aborts` to `high_risk_execution`. Recursive deletes and setting a setuid bit are `high_risk_execution` everywhere. Turning text into bytes and back is `explicit_casts`. SQL `DELETE` is `state_mutation`, and so are `TRUNCATE` and `SELECT INTO` in PostgreSQL and Db2. Hooking up a handler is `listeners` only. An `rce_funnel` hit counts once, where it used to count 50 times.
- **Writes and locks.** In Python, a first assignment no longer counts as a mutation (#11873). Removing an element now does, in Python and PHP, and no longer counts as cleanup (#12177). JavaScript and TypeScript count more kinds of write (#11901, #11912). Creating a lock no longer counts as using one (#12175, #12177).
- **Functions.** SQLite no longer counts views and indexes (#11583). Solidity no longer counts errors and events (#11637). Nim and Fortran skip declarations with no body (#11539, #11642). OCaml counts nested functions (#11515). C and C++ functions that share a name with a macro are kept (#11840).
- **Classes.** `class_start` counts where a type is declared. It leaves out uses of a type in C, forward declarations in C++ and ABAP, extensions in Swift and Objective-C, implementation blocks in Objective-C and ABAP, and interface blocks in Fortran. C++ now counts plain enums, and Solidity counts structs and enums (#11369, #11393, #11572, #11564, #11506, #11499, #11486).
- **Other signals.** `memory_alloc` no longer counts frees in C, Swift, Lua, Haskell, Kotlin and Fortran (#10891, #10999, #11098). `events` needs a call on something event-like, and `dependency_injection` ignores generic words (#11080, #11082, #12445). Java `final` classes and methods no longer count in `immutability_locks` (#11830).
- **Ratios.** A function's `control_flow_ratio` now divides by coding lines and can exceed 1 (#11698). `encapsulation_ratio` is NULL in languages with no rule for globals. It used to read 1.0, a perfect score (#11893).

This list comes from the merged pull requests and leaves out smaller moves. The output schema was not audited column by column.

</details>

### Keyword rules and vocabulary depth

GitGalaxy counts language keywords by family, such as I/O, locking or error handling. These counts feed the scores and reports you see. Each family has a rule for each language it applies to, and we call one such rule a pair.

**What we found.** Most rules caught the main form of a construct and missed other common ones. Our tests mostly asked whether a rule fired by mistake, for example inside a comment. Few asked whether it found the real thing.

**What we did.** For each family we wrote down what it should count. An AI model then wrote test cases from that description without seeing the rules, and part of its work stayed sealed. Gemini wrote the larger set. Fresh Claude sessions wrote the core one, and the COBOL and JCL one below. Other Claude agents fixed the rules on the open cases. Then we opened each sealed set and scored it once.

| Sealed cases (#12484) | Rules on the morning of December 29 | Rules after the fixes |
|---|---:|---:|
| 12 core languages, 72 pairs | 359 of 584 (61%) | 541 of 584 (93%) |
| 58 languages, 976 further pairs | 3,398 of 6,617 (51%) | 5,567 of 6,617 (84%) |

False hits on lookalike code fell from 235 to 102 of 3,526 in the larger set. A separate sealed set found 178 of 208 forms in COBOL (86%) and 43 of 86 in JCL (50%).

**Limits.** The cases are short, clean snippets, about seven real forms to a pair (eight in the core set) and three or four lookalikes, so the scores say how many common forms a rule finds. They do not measure accuracy on real code. Twelve more decisions about what a family should count came after the scoring, and these sets have not been scored since.

**Where it stands.** Counting other rounds, 1,205 of the 1,790 pairs have a sealed score, including 376 of the 407 in the core languages. The 31 core pairs left are in `safety`, `state_mutation` and `panics_and_aborts`. The next step is a review on real repositories, and no pair has passed it yet. The weakest families are LLM API calls, system configuration changes and server-side rendering. The weakest languages are Makefile, JCL, Ruby and REXX. [The full matrix](https://github.com/squid-protocol/gitgalaxy/blob/main/docs/keyword_depth/matrix.md) shows every pair, which it calls a cell.

### COBOL to Java

This section is for teams moving COBOL to Java. If you only scan code, skip to *New commands and reports*.

#### Typed fields

A COBOL program keeps its variables, called fields, as mainframe bytes. Our generated Java used to keep many of them that way too, and converted them on every use. Now a field is an ordinary Java value unless a statement depends on its bytes (#10822).

| Fields held as ordinary Java values | December 25 | v2.14.0 |
|---|---:|---:|
| All counted fields | 11,550 of 15,278 (76%) | 13,242 of 15,290 (86.6%) |
| Without 1,197 overlaid (REDEFINES) fields that no statement names | 11,550 of 14,081 (82.0%) | 12,045 of 14,093 (85.5%) |

Those 1,197 fields are most of the rise in the first row. Typing them changes nothing the program does (#12167).

The counts cover 364 programs (363 on December 25), our own test programs included. They leave out 11,329 screen-map fields, which stay as bytes, and the records a program shares with files or callers. About two thirds of the fields still held as bytes have a shape we do not type yet, such as overlaid records, tables and numbers with no initial value. The others are used as bytes by some statement, mostly on data from outside the program.

After the change became the default, all 443 test cases matched the COBOL again (#12291). They ran in the dispatcher style our test tool uses. The structured style that `port_runner` writes by default was not rerun with this change. In its last recorded run, before this change, 17 of 416 cases failed, all in our own CICS test programs (#11799).

#### IBM assembler (HLASM)

Some COBOL systems call routines written in IBM mainframe assembler. The translator rewrites the assembler as COBOL, and the usual path then produces the Java. It now handles batch routines as well as CICS programs, with packed-decimal arithmetic, table scans, loops and subprogram calls (#11938). A form it does not know is refused by name. The 96 operation codes include 17 branch aliases such as `BE`.

The new harness reads the assembler's record layouts (DSECTs), generates inputs from them and compares results field by field (#11924).

**Checked on an old IBM system.** We wrote the translator and its tests from the same reading of IBM's manual, so a misreading could pass unnoticed. To check, we ran 361 short instruction tests on MVS 3.8J, a 1981 IBM release, under the Hercules emulator. It agreed with our reading on 352. The first run of a whole routine also exposed a real mistake, a lost return code, and the translator now refuses that form (#11931).

<details>
<summary>The nine differences, and CardDemo's date routine</summary>

- All nine differences are `SLA`, a left shift, by 32 or more bits. IBM's manual allows shifts up to 63, and the emulator's results match a count taken modulo 32. We follow the manual.
- These tests compared the emulator with our own interpreter of the manual. They did not run the generated Java.
- A date routine adapted from CardDemo's `COBDATFT`, with its operand lengths corrected, agreed on 9 of 9 calls. The translator refuses CardDemo's original by name, because it reads past the end of its literals.
- MVS 3.8J is much older than z/OS, and these runs are not repeated in CI.

</details>

#### Evidence levels

Levels are as of this release's commit, `e2e308b19c`, December 30. The latest evidence refresh measured commit `05ad5b8f3f`. L4 means the Java matched the COBOL in every test run, and those runs took every branch except listed exceptions. For L5 we also plant small bugs in the Java, often a fixed random sample of them. Each one the tests miss needs a written reason, such as that it cannot change the result.

| Estate (a set of programs) | Programs | L4 or above | L5 in v2.13.0 | L5 in v2.14.0 |
|---|---:|---:|---:|---:|
| AWS CardDemo | 44 | 42 | 2 | 35 |
| CICS Async API credit-card example | 10 | 10 | 1 | 3 |
| CICS Banking Sample Application (CBSA) | 31 | 31 | 6 | 5 |
| CICS GenApp | 31 | 31 | 0 | 0 |
| DBB Mortgage Application | 6 | 5 | 0 | 0 |
| IBM example-health-apis | 29 | 27 | 0 | 0 |
| zECS | 7 | 7 | 1 | 0 |
| **Total** | **158** | **153 (96.8%)** | **10** | **43** |

These are public sample applications. GitGalaxy is not affiliated with or endorsed by IBM or AWS.

- **Why L5 rose.** Most of the gain is in CardDemo, where more of the missed bugs now have a written reason or a test that catches them. CBSA and zECS lost programs, mostly because typed fields changed their Java and some of the bugs the tests now miss have no written reason yet.
- **The L5 rules changed too.** L5 now reads the latest run (#11770), and a program keeps its level while that run is out of date (#12395). We did not recount v2.13.0 under these rules.
- **What L5 rests on.** We tried 27.7% of the possible planted bugs across all measured programs, and the tests caught 46.4% of those. In CardDemo it was 17.9% and 54.6%. The written reasons have not been independently audited.
- **Where to check.** [The progress page for that commit](https://github.com/squid-protocol/gitgalaxy/blob/643f9050c2/docs/language_status/progress.md) lists every program and level.

<details>
<summary>Whole jobs, IBM MQ and IMS</summary>

- **Whole jobs have their own ladder.** 22 of CardDemo's 38 operating jobs reach its top level, S5, and 2 more depend on an assumption (#8888, #11983). Each job ran as part of a longer cycle and its output matched the COBOL side's. In that cycle, every Java step read what the Java step before it wrote. The test harness still runs the steps one at a time.
- **IBM MQ and IMS are partial.** 24 of 25 MQ calls are modeled, and none of the 18 MQ behavior rules has been matched to IBM's documentation yet. For IMS, 3 of 18 rules are matched. Neither ran against a live system.

</details>

**Limits.** We tried one estate without having seen it before, example-health-apis, and none of its 29 programs translated completely on the first try. The rules for the other estates were developed on those estates, so the table does not predict a first try on yours. The reference for the COBOL is GnuCOBOL and IBM's documentation. Nothing here was measured on z/OS.

### New commands and reports

- **`gitgalaxy calls SCAN_DB FUNCTION`** lists who calls a function and what it calls, two calls out (#8955). We asked whether it listed the functions that later fixes changed in other files, in eight C, Go and Java repositories. It missed 73% to 93% of them, and still caught 2.5 to 22 times as many as random picks from the same directory. In five of the eight, listing nearby functions in the same file found more of the whole fix, so read that file first. [How it was measured](https://github.com/squid-protocol/gitgalaxy/blob/main/docs/wiki/08-30-call-neighbourhood.md).
- **`gitgalaxy similar`** finds functions in one scan that nearly match those in another (#11183). `gitgalaxy scan --include-vendor` reads the third-party folders a normal scan leaves out (#11132). Two matching functions may still behave differently.
- **`gitgalaxy evolution REPO`** writes a one-page history of a repository from Git alone (#8716).
- **Unreferenced functions** are listed in the architecture brief (#3266). Calls the scan cannot link can make a live function look unused, so check before you delete.
- **Time handling** has its own section in the brief. It shows where code waits with no timeout or retry limit (#11518). It has not been tested against outcomes such as real outages.

### Scan speed

| Database-only scan, median of three | v2.13.0 | v2.14.0 |
|---|---:|---:|
| React | 107 s | 43 s |
| curl | 21.4 s | 20.0 s |
| MicroPython | 30.0 s | 33.5 s |

**React is more than twice as fast, and MicroPython is about 12% slower.** We have not found the cause of the MicroPython slowdown. We ran both versions in turn on one shared machine, and the last round was noisy.

In November and December, three changes had made scans slower (#11020). A step for JavaScript ran a slow search. Every worker process walked the whole Git history again and threw the result away. Long lines were read again for every rule. CI missed all three because it checked what a scan writes and never measured what it costs. It now checks both (#11023).

An earlier comparison put React at 24 s in early November, so it is still slower than it was then.

### Accuracy checks

Precision is the share of what we report that is right. Recall is the share of what is there that we find.

| | v2.13.0 | v2.14.0 |
|---|---:|---:|
| Names of called functions, 33 languages: precision | 98.2% | 98.7% |
| Names of called functions, 33 languages: recall | 98.0% | 98.5% |
| Keyword rules at 0.9 or better on both, against a parser (function and class counts left out) | 189 of 218 | 308 of 341 |

- **Linking a call to the right function barely moved.** Python went from 54.8% to 55.0% of links found, Kotlin from 54.5% to 55.3%, and the other nine measured languages did not change. Caller counts are still lower bounds.
- **Most of the keyword gain is new coverage.** Leaving out function and class counts, the parser check grew from 19 languages to 38. Of the 218 rules scored in v2.13.0, 191 now reach 0.9.
- **Scheme and Ada lost ground on called names.** Recall fell from 85.5% to 84.0% in Scheme and from 99.3% to 98.6% in Ada. Precision slipped by 0.1 points in C# and Swift. The largest gain was F#, where recall went from 42.1% to 83.7% and precision from 78.9% to 96.2%.

### Known limitations

- Many calls made through C macros are not linked, and neither are calls through framework routing, message topics or HTTP. CUDA and notebook files are not read. [What GitGalaxy reads well, and what it does not yet](https://github.com/squid-protocol/gitgalaxy/blob/main/docs/what_it_reads_well.md) lists the gaps.
- The COBOL translator itself still runs as a Python module, `python -m gitgalaxy.tools.cobol_to_java.port_runner`. `gitgalaxy cobol to-java` writes the Spring Boot project around it.

Changes in full: [v2.13.0...v2.14.0](https://github.com/squid-protocol/gitgalaxy/compare/v2.13.0...v2.14.0)

