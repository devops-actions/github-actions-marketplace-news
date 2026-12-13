---
title: Set up Sable
date: 2026-12-13 15:04:13 +00:00
tags:
  - Rikarin
  - GitHub Actions
draft: false
repo: https://github.com/Rikarin/Sable
marketplace: https://github.com/marketplace/actions/set-up-sable
version: v0.15.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The Sable action automates the process of compiling, running, testing, benchmarking, formatting, linting, documenting, debugging, and managing packages written in the Sable programming language. It provides a streamlined workflow for developers to work with this system-level language that emphasizes memory safety without garbage collection, reference counting, move checking, and compile-time checks on memory usage.
---


Version updated for **https://github.com/Rikarin/Sable** to version **v0.15.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/set-up-sable) to find the latest changes.

## Action Summary

The Sable action automates the process of compiling, running, testing, benchmarking, formatting, linting, documenting, debugging, and managing packages written in the Sable programming language. It provides a streamlined workflow for developers to work with this system-level language that emphasizes memory safety without garbage collection, reference counting, move checking, and compile-time checks on memory usage.

## What's Changed

## Changes

- The bootstrap pin is 0.14.0, the release just made: compiler/ is built by it and may use what it has
- Snappy reads the length of a long literal in the input's last bytes one at a time, not four past its end (Part of #852) (part of #852)
- The compiler's baseline on Linux and macOS: the release port's rows and the C# 0.9.3's, from master's nightly Benchmarks run 48865028037 (Fixes #666, Part of #707) (fixes #666; part of #707)
- CI updates apt without Microsoft's feed, which nothing but libmsquic needs and which has refused runners with 403
- '_ = f()' and 'f()' lower to the same SIL: a case dumps it as lowered, before any pass (part of #804)
- A big module's functions are dealt to its parts in the order of their names: an edit elsewhere moves no hot function to another part (part of #804)
- 'sable lint' and 'sable check' take --target; compiler/src, examples/ and tools/ are held free of unused_private and unused_internal (part of #792)
- Sable.Security: tpm attestation (WebAuthn §8.3), the last format refused (part of #281)
- A library for WebAssembly, or another system's objects from macOS, is archived by an llvm-ar or not at all (Part of #844) (part of #844)
- An object that escapes only on a path 'unlikely' guards is made in the frame, and a box handed to a check's message path is moved out as any object is (part of #638)
- A Char is searched for by its UTF-8 bytes: contains(character:), indexOf(character:) and split(separator:) as fast as a String pattern (Fixes #855) (fixes #855)
- A frame array sliced and grown, copied by a loop that changes it, compared, or popped has no runtime header (Part of #626) (fixes #857; part of #626)
- A mutating method of a protocol's extension changes a required property where the conformer keeps it (Fixes #815) (fixes #815)
- Task.limited's closures written with no type: the pinned 0.14.0 infers T from a closure returning a plain value (Fixes #848) (fixes #848)
- XslTransform's resolver is 'resolver ?? xsltReadFile', no longer written out as an if let (Fixes #814) (fixes #814)
- TlsServerTrust.Validated carries the verifier and the @Sendable check itself; the TlsCertificateValidation class that wrapped them is gone (Fixes #817) (fixes #817)
- sable check: the roots of each function checked on -j threads, unused_internal's places appended in place, sil checks timed by part (Part of #706) (part of #706)
- Sable.Transactions: ambient transactions, enlistment and a unit of work, System.Transactions' (part of #248)
- A mutating call on an existential's property reads it through the witness and writes it back through the setter (fixes #859)
- A program's entry file may hold statements at its top level, which are its main (Fixes #845) (fixes #845)
- A body whose lowering fails is reported, never left a trapping stub unsaid (fixes #858)
- Sable.Mediator: requests, notifications, streams and pipeline behaviours over the service collection (fixes #133)
- Sable.Data: the database provider interface, ADO.NET's System.Data.Common (fixes #117)
- The library's last stand-ins for runtime builtins go, now 0.14.0 is pinned (fixes #751)
- 'sable fuzz' starts the fuzzer from a shell, so that libFuzzer is not held to the peak of the compiler that built it; the core LibraryInterfaceTests compiles is made when a test asks (Part of #853) (part of #853)
- A known value cast to a witness's own type parameter is asked of its metadata when compiled once (fixes #864)
- A requirement generic in its own parameter takes closures and generic types of it through a witness table (part of #863)
- Sable.Mediator: a behaviour is given the rest of the pipeline as a closure, and streams have behaviours (fixes #863)
- A compound assignment to part of a place with accessors opens the place once (fixes #862)
- References answer from the analysis before an edit, and a check of a library module holds less of the tree (Part of #703) (part of #703)
- A mutating call through a subscript's 'modify' evaluates its arguments first, calls and all, and changes the value where it is kept (fixes #860)
- A type's hash is kept by its record's address: a name is hashed once, not at each lookup (part of #865)
- An async frame is counted only for SABLE_STATS (part of #865)
- A service's entry is found without copying out its key's list (part of #865)
- A frame array of elements sized at run time, lent, sliced or grown, has its header in a block of the frame (Part of #765) (part of #765)
- The repository is held free of #793's warnings: lib, compiler/src, tests/lib, examples and tools have none (fixes #793)
- An argument of implicit members chooses the overload whose type has them (fixes #866)
- Fixes #849: an 'is' test narrows an optional past what it holds, and to a protocol's existential (fixes #849)
- '==' and '!=' compare an optional of an optional by what it holds, and '.Some(none)' is no 'none' (fixes #850)
- redundant_types reports 'RawPtr.null' and a type before a member under try or await, but not an argument that binds the callee's type parameter; it tries no generic name that nothing could infer (part of #795)
- The library, its tests, its doc examples and the examples write no type redundant_types finds would be inferred the same (part of #795)
- An optional of an enum is held in the enum's spare tag values (Fixes #851) (fixes #851)
- A value passed for a generic optional is wrapped, and says what the optional holds (fixes #874)
- An optional converts to an optional of it at any depth, so 'Int??? == Int?' compares by what they hold (fixes #875)
- Lints: redundant_types parses each trial from the file's own parse, unused_import skips the import lines by place (Part of #861) (part of #861)
- Constants: lowerDemanded goes through each function once; selfhost.md times what is left of #861 (Part of #861) (part of #861)
- A protocol's extension sets a static requirement where the conformer keeps it (fixes #868)
- A compound assignment to the whole of a place with accessors evaluates its right side first; a computed object is read once for a write-back (fixes #869)
- A plain value passed for a 'T?' of a recursive generic call is wrapped (fixes #878)
- A generic struct with closures of its parameters is laid out at run time, its closures converted where it crosses to code compiled once (part of #867)
- A protocol's extension sets an instance requirement an array, slice, dictionary or optional meets (fixes #882)
- A recursive call whose closure settles T is held to T's constraints (fixes #885)
- A generic type called bare takes its arguments from the type its place wants, and redundant_types reports them written out (part of #876)
- The library's tests write no generic arguments the type wanted gives (#876) (fixes #876)
- A narrowed read whose test a specialisation can never make hold is a trap in a branch that never runs (fixes #879)
- A protocol's extension indexes through a subscript requirement an optional meets
- GreenNode.init stores what it is given: a node without annotations, diagnostics or a value makes no holder and releases nothing it does not keep (part of #881)
- Constants lower a class's methods only as a vtable can reach them, and a check takes a constant from an earlier compilation where nothing it sees differs (Fixes #880) (fixes #880)
- A generic type called bare with nothing to give its arguments is refused at binding (S3022), not in lowering (fixes #886)
- A generic struct, union or tuple made in code compiled once is erased to an existential (part of #883)
- A subscript requirement an array extension meets with its own is that subscript, not the array's indexing
- Reading and stepping at a String.Index, and searching from the end, are Sable's (part of #871)
- A static member is reached on a sugared type: Int?.make(), Int[>..].make(), [String: Int].make() (fixes #884)
- The processor's instructions for checksums and cryptography are builtins on SIMD, compiled for their family and asked for once as the program runs (part of #873)
- The CRCs fold in Sable.IO.Hashing over the carry-less builtins, and runtime/checksums.c goes (part of #873)
- LayoutEngine.position is inlined into applySubtables again: text-shape no longer pays a call and a frame for each GPOS subtable it applies (part of #856)
- A build for speed aligns functions to 16 bytes and loops' headers to 32, so a hot loop's time does not move with where its function lands (part of #887)
- A constrained conformance's Self is the conformer as its 'where' clause makes it: [String: Int] meets Self for 'extension Dictionary: Made where Key == String, Value == Int' (fixes #889)
- A generic struct with closures of its parameters made in code compiled once is erased to an existential, its closures converted by a reconvener (fixes #883, #867)
- A bare name in a case compares with what it names; only 'let' and 'var' bind (fixes #890)
- A conformance's diagnostics name an array or an optional as written, not its carrier, and a duplicate conformance is reported at the extension that repeats it (fixes #893)
- SIMD.lookup is pshufb in a function compiled for SSSE3: the AVX2 and AVX-512 builds, and one using the processor's instructions (part of #891)
- Simplify asks SimdBuiltins whether a SIMD builtin is pure or only traps, and nothing else decides it (fixes #892)
- AES and its modes, and GCM's GHASH, are Sable's over the instruction builtins, and runtime/cipher_blocks.h goes (part of #873)
- A String's bytes are a U8[:] a loop reads with no check, and a vector load from one checks once where the loop has (part of #888)
- TensorPrimitives' sums, products and elementwise arithmetic are '@vectorised' Sable, and runtime/vectors.c is gone (part of #872)
- Base64 and Hex in blocks are '@vectorised' Sable over byte shuffles, and runtime/codecs.c's block paths go (part of #872)
- A string's keyed hash is Sable's, and arrays' rotate and mismatch and the inline layout's validation stay C, each saying why (part of #872)
- A generic struct with closures of its parameters made in code compiled once reaches an existential of a protocol and comes back from a type parameter, and a type made at run time is named as Sable writes it (fixes #894)
- SHA-1's, SHA-256's, SHA-512's and Keccak's kernels are Sable's over the instruction builtins, and runtime/crypto.c keeps Montgomery's product alone (part of #873)
- ChaCha20 and Poly1305 are Sable's over SIMD, and runtime/cipher_chacha.h and cipher_poly.h go (part of #873)
- A '@vectorised' function that takes or gives a vector has its AVX2 and AVX-512 builds, each called through an entry that takes the vectors in memory (fixes #895)
- A function compiled for AVX by its instructions calls copies of what a wide vector crosses to, and is called by the baseline through an entry, so AES-GCM's VAES strides use helpers and 32- and 64-byte loads again (fixes #896)
- A loop's index stepped under a test of its sum against a count is proved in range, so the sum and the step wrap and the loads' checks fold (part of #897)

**Full changelog**: https://github.com/Rikarin/Sable/compare/v0.14.0...v0.15.0

