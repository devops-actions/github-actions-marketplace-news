---
title: Set up Sable
date: 2026-12-11 07:10:10 +00:00
tags:
  - Rikarin
  - GitHub Actions
draft: false
repo: https://github.com/Rikarin/Sable
marketplace: https://github.com/marketplace/actions/set-up-sable
version: v0.13.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Sable is a systems language that combines C#-style syntax with Swift-style value semantics, Rust-like move checking, and compile-time memory safety. It automates tasks such as memory management, error handling, and protocol adherence, making it a powerful tool for building robust applications in a familiar yet modern syntax.
---


Version updated for **https://github.com/Rikarin/Sable** to version **v0.13.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/set-up-sable) to find the latest changes.

## Action Summary

Sable is a systems language that combines C#-style syntax with Swift-style value semantics, Rust-like move checking, and compile-time memory safety. It automates tasks such as memory management, error handling, and protocol adherence, making it a powerful tool for building robust applications in a familiar yet modern syntax.

## What's Changed

## Changes

- The bootstrap pin is 0.12.0, the release just made: compiler/ is built by it and may use what it has
- Destructuring assignment's tests cover optional chains, computed properties, subscripts and tuple elements as places, and name a place that only reads (part of #662)
- An array is trimmed of an element at its ends, and finds the last run of elements a vector at a time where a lane can hold them (fixes #595)
- shape.py deletes the default ignorables where hb-shape is given --remove-default-ignorables, so CMAP-1's unmapped variation selector agrees with HarfBuzz (fixes #649)
- The by-key set operations and distinct(byKey:) remember keys in a [K: Void], whose entries take half the room a [K: Bool]'s do (part of #593)
- A single file built in two directories is the same program, optimised or not: reproducible-build-tests says so (part of #686)
- Tests run every OtlpProto message, and Dns, TcpStream and UnixStream's untested paths, so the four files meet their coverage thresholds (part of #779)
- When stages 2 and 3 of the bootstrap differ, bootstrap.py says where, and CI keeps both (part of #686)
- A JSON writer escapes as a TextEncoder says: PrintOptions.encoder, .NET's JsonSerializerOptions.Encoder (part of #241)
- A loop that counts down to a bound is checked once, before it: VersionLoops takes 'while i >= lo { a[x + i]...; i = i - 1 }' (part of #774)
- The incremental parser keeps what each member's parse read by the member's node, by identity, as the C# did (fixes #578)
- Sable.DependencyInjection passes a registration's closure on as it is, now that a function converts to a function type it is a subtype of (fixes #633)
- Sequence's joins and set operations by key have lazy views: .lazy.join, groupJoin, leftJoin, rightJoin, union, intersection and subtracting(byKey:) hash their side once an iterator first asks and keep no pair, as LINQ's do (fixes #593)
- '@protobuf' writes a oneof's set field at its number, so every field is written in the order of its number and the bytes are ProtoMessage's (fixes #780)
- Core: a VersionRequirement has alternatives (||, union), reads npm's syntax and NuGet's intervals; Version and VersionRequirement are Serializable (part of #240)
- A call through a vtable, a closure or another unit's declaration is told that a reference it returns is not null and not undefined (part of #635)
- Process: list and find the machine's processes, and inspect, signal and wait for any of them (part of #592)
- A frame array sliced and then written, or sliced and of counted elements, has no runtime header: its slices hold it through a count in the frame's header (part of #626)
- Concurrency and Collections: reset events, a blocking queue, a bag, reference atomics and more async-sequence operators (part of #600)
- Text and Globalization: single-byte code pages, byte order marks, title case, case by language, search by a collator, a regex step limit (part of #601)
- A unit lays out a library class whose deinit another unit defines only where it uses the class, so a warm build importing Sable.IO or Sable.Crypto parses none of the library's files (fixes #755)
- The library calls the builtins 0.12.0 knows: file_lock, array_unshare and bytes_file_read, with no stand-in; make_immortal is one a declaration may name (part of #751)
- A decompressing reader writes into the caller's slice where it lies: a decoder decompresses into a slice as well as at a buffer's end, and the reader's input is rented from the thread's pool (part of #589)
- S3460: '@sideways' marks a reference of any class as no step of a way round (fixes #782)
- Drawing: a path built, measured, flattened and drawn every frame allocates nothing (fixes #468)
- Process: open a file with its application, and start a program detached, in a process group, without a window, as a user, at a priority, on processors (part of #603)
- Core: a format template at run time, number patterns through one parser, and floats rounded to decimal places (part of #597)
- Packages: the resolver and manifests use the library's Version and VersionRequirement; VersionSet, the interval algebra, moves to Sable.Core (part of #240)
- An optimised program's 'const' tables are not built and copied in by its main, and a table of rows is a constant too (part of #768)
- YamlNode.target and FlagsType.raw are '@sideways', now that the bootstrap compiler knows it (fixes #733)
- A scalar is told it is never undefined, as a parameter, a result and a field's load; what raw memory and C give is frozen (part of #772)
- The compiler tests' runner tests its own steps, and the last held-back CodeGen tests are cases: frame sizes, backtraces, systemd's socket, a cross build (part of #687)
- bindgen: --dynamic writes no table of no function, and an Objective-C one is of the C functions alone (part of #623)
- bindgen: a class property assumed nonnull is of its class (part of #622)
- Progress bars left on standard error are erased however the program ends: an exit, a panic or Ctrl+C (part of #711)
- An @immortal global set up on first use has its object laid out in memory of its own too, and its initialiser inlines what makes the object, so Locale.invariant.tag is again one load from a known address after the token test (part of #761)
- A frame array of elements sized at run time, and an inline block of the frame nothing counts, have no runtime header (fixes #787; part of #765)
- tools/fuzz/common.sh is gone with the scripts that sourced it; the docs say the C# fuzzers went and the compiler's @fuzz targets took their place
- A trap's status in the stripped-backtrace case is -6 as the runner gives it on Linux and macOS, and the left-running case shows the inner run's error (part of #687)
- reproducible-build-tests compares with Git told the files' line endings are left alone (part of #686)
- argument-labels-are-offered-first checks the sort of 'to:' against a keyword's, not every item's number
- sable run takes --imports for the browser as sable test does, a package's run for a device target runs there, and a package's tests/**/*.imports.mjs give its browser harness the page's imports with no option (part of #619)
- sable test --target builds a harness for another machine and says it did not run it, and a workspace's members are tested for the target (part of #618)
- A frame object with no header leaves out the header's bytes as far as the heap's alignment, as a compiler unit test (part of #690)
- Sable.IO: DriveInfo, file attributes, rename events, pipes over streams, console redirection, binary streams (part of #602)
- Text: the multi-byte code pages, Shift_JIS to EUC-KR, and code pages in TextReader and EncodingWriter (part of #601)
- Globalization: names of languages, regions, scripts, currencies and locales; a collator's kana and width switches (part of #601)
- Process: start a program as another Windows user, by the user's name and password (part of #603)
- Process: a child found by its id waits until it is past its exec, and a mid-exec cmdline is no arguments, not a kernel thread's [] (part of #592)
- RunningProcess's untaken branches are tested (part of #592)
- A higher priority is refused by what the system lets this user do, not by whether it is root (part of #603)
- sable <name> runs a package's sable-<name>: from the workspace's tools, then $SABLE_HOME/bin (part of #786)
- Core: VersionRequirement.parse(npm:) checked against node-semver's test fixtures; U+FEFF is white space, '1.x.x-alpha' a range, ',' no separator, and a requirement only refused pre-releases could match is empty (part of #240)
- OperatingSystemVersion is DottedVersion, .NET's System.Version: two to four parts, a strict parse and a lenient reading of a system's text (part of #240)
- Version is tested against every one of semver.org's test vectors: the FAQ's valid and invalid strings, in its order, and the specification's examples (fixes #240)
- Timed and tried locks, a task's status, and a named event: the rest of #600 (fixes #600)
- A test harness makes its cases outside its async entry, so WebAssembly takes a module of many tests (part of #600)
- An element kept across a call that may write its array is copied once, and only its bits where only they are read (part of #784)
- An element copied into a slot over a value that may run a deinit is copied once too (part of #784)
- An element copied over a value of any layout is copied once, what the value held let go of after (fixes #784)
- A build drawing its progress bar says its warnings above the bar as soon as they are found, not after the bar is erased (part of #711)
- Console's status lines and their erasing are tested (part of #711)
- Core: Formattable writes into a caller's UTF-8 buffer, and an interpolation into a TextBuilder makes no string for a number (fixes #597)
- Benchmarks hold a branch to its base on the same runners, gated on exact counts (part of #789)
- HTML escaping is one allocation of the room it takes, and none where nothing is escaped; every named reference of the WHATWG table is checked read (part of #241)
- sable doc escapes its pages with Html.escape, not a function of its own (fixes #241)
- A union's boxed case taken apart by a match is rebuilt in its box's memory, its fields taken (part of #637)
- A failed check's message is built out of line, so an accessor guarded by one is inlined (fixes #785)
- A '/' an undo or a redo puts back does not bring the doc comment's skeleton back (part of #699)
- In a program built in units, a global set up on first use is defined by its own unit alone, so an @immortal one's object is laid out in memory of its own there too (fixes #761)
- On wasm32 a vector of F16s is compared a lane at a time, and an F16's bounds check before it becomes an integer compares floats, as a scalar F16's comparison already did (part of #625)
- The server sends a ticket only to a client that says psk_dhe_ke, so a client that stops saying its PSK modes fails the loopback tests, not only against OpenSSL (part of #777)
- The uninitialised-memory lldb case shows a metadata marker it makes itself, not one left by the caller's frame pointer (fixes #741)
- A Command holding a Windows password stays Sendable: the password is masked bytes, not a function returning it (part of #603)
- AGENTS.md and CONTRIBUTING.md say when a function is @discardable, and that its calls write no '_ =' (part of #791)
- ConsoleTests is formatted after its two sets of new tests were put together (part of #711)
- The test runner names a case's missing output from the root's drive or as a full path, so a case on another Windows drive fails cleanly (part of #687)
- The shell completions name `sable test --emit` (part of #600)
- A plain element lent out of line across a call that may write its array is read where the array holds it (part of #788)
- PromoteToStack follows an object into a struct or a tuple, what is taken out of one, and a local slot whose struct it is stored in a field of; an async function's lowering follows them too (part of #710)
- A Linux program has a SHA-1 build ID of its own bytes, and a package's libraries are the same bytes wherever they are built (part of #686)
- A split module's part inlines the small functions other parts define, as the whole module did: each is given to the parts that call it as 'available_externally' (part of #783)
- A directive line inside a branch of '#if' not taken is dimmed with the branch (part of #698)
- A release's pin job says how to finish when it may not open the pull request, and the bootstrap names the C compiler its stages are built with (fixes #705)
- sable check spends less on the root checker's fixed points, the template tables' protocols and placing statements (part of #706)
- A first-use global's token is tested once where one read dominates another: Simplify's common subexpressions take in its global_addr (part of #796)
- needless_discard (S3311): '_ = f()' where 'f' is '@discardable' is a lint whose fix removes '_ =', and the 576 such discards in the repository are gone (fixes #790)
- @discardable where a library call is made for what it does, and the 430 '_ =' it made needless dropped (fixes #791)
- At -Os and -Oz, copies of a generic function that differ only in the classes they hold share one body (part of #639)
- The random tests' chi-squared is a normal deviation by Wilson and Hilferty, so an unseeded draw fails three times in ten million, not once in 600
- The #784 cases' SIL views see their Heavy made in the frame: its destroys are uncounted
- The needless '_ =' the batch's other commits brought are dropped, as needless_discard asks (part of #790)
- Lints of wasted work and repeats (S3320-S3333): isEmpty over a count, first(where:) and contains(where:) over filter, min()/max() over sorted(), flatMap over map+joined, the same operand, condition or key twice, '?? none', 'if let _', a dropped enumerated() offset, and the force lints (part of #794)
- The library, the compiler, the tests, tools and examples are clean of the wasted-work lints: isEmpty for a count compared with zero, '!= none' for 'if let _' (part of #794)
- The lint lists name needless_discard beside the wasted-work lints, and explain's cases take S3311's page (part of #794)
- unused_result and needless_discard leave a value block's last line alone; unused_local offers no fix for a var written after its declaration (fixes #799, #800)
- Swift's correctness warnings: infinite recursion, a cast whose answer is known, none against a value, an optional in a string, await over nothing, an unused capture (part of #793)
- What the checks of #793 find in lib, compiler/src, tests/lib and examples (part of #793)
- The redundant_types lint (S3340) reports a type written where it would be inferred the same without it (part of #795)
- The library, its tests and the examples write no type redundant_types finds would be inferred the same (part of #795)
- The nightly workflows start at 03:42 UTC, off the hour GitHub's scheduler is busiest at
- global-order's stored-closure case writes what identical_operands and redundant_types do not report, and the deque's trap is at its line again (part of #794, #795)
- sable fix finds what a file #embeds, and takes a level in a package as sable lint does (fixes #805)
- The compiler's sources write no type redundant_types finds would be inferred the same (part of #795)
- The expected text of the lint tests names the lints this branch has (part of #795)
- '_ = f()' and 'f()' compile to the same code: a discard makes no '()' the inliner counts, and a match statement drops each arm's value (part of #804)
- Lint levels in package.sb's lints: and a workspace's shared: lints:, unknown names and levels reported at the manifest's line, lint names completing in the language server; sable.toml is no longer read as a manifest (evaluator, ManifestEditor, registry, LSP watch, VS Code activation and schema gone), and every test and example writes package.sb (fixes #801)
- file-copy, file-metadata and shapes allocate what they did before 0.11.0, but for FileMetadata's eight new integers (part of #807)
- unused_private reports private properties nothing reads, and unused_internal (S3315) non-public declarations no file of their module uses and cases nothing makes (part of #792)
- Dead declarations unused_private and unused_internal found are deleted (part of #792)
- The lint pages and tests that came with #793, #794 and #795 meet unused_internal, and the compiler's merged lines redundant_types (part of #792)
- sil/simd's listing of zip gives its column after the library's redundant_types clean-up (part of #795)
- Fixes for CI run 48640517067: the NumPy generator writes Tensor( where the context gives the type, as the cleaned file does; the syntax generator's cases write .token/.list; sable fix names a file with '/' as diagnostics do; FileTests' cases are a growable array, appended to off Windows; the corpus has jolt-falling-boxes' package.sb (part of #795, #805, #807, #801)
- StartTests: where renice is refused, a higher priority is refused or the system gives it all the same, as macOS runners do; the child never runs at another priority than the one asked for (part of #592)

**Full changelog**: https://github.com/Rikarin/Sable/compare/v0.12.0...v0.13.0

