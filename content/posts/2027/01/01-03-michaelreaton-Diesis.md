---
title: Check Lean proofs with Diesis
date: 2027-01-01 03:08:44 +00:00
tags:
  - michaelreaton
  - GitHub Actions
draft: false
repo: https://github.com/michaelreaton/Diesis
marketplace: https://github.com/marketplace/actions/check-lean-proofs-with-diesis
version: v2.2.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Diesis is an automated tool that checks C# methods by translating them into a format compatible with Lean 4 and proving their correctness using multiple kernels. It identifies edge cases where the method might fail, such as negative or very large inputs, and provides proofs for these cases to ensure the method behaves correctly for all possible inputs.
---


Version updated for **https://github.com/michaelreaton/Diesis** to version **v2.2.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/check-lean-proofs-with-diesis) to find the latest changes.

## Action Summary

Diesis is an automated tool that checks C# methods by translating them into a format compatible with Lean 4 and proving their correctness using multiple kernels. It identifies edge cases where the method might fail, such as negative or very large inputs, and provides proofs for these cases to ensure the method behaves correctly for all possible inputs.

## What's Changed

**Please update, whatever you use Diesis for.** This version repairs a wrong verdict of the kernel, and models of C# methods that did not say what .NET does. We found all of them ourselves. No user has reported one, and each has a test that fails without its repair.

**Several workers could accept a proof of `False`.** When more than one worker checks an exported file, 2.0.0, 2.1.0 and 2.1.1 can accept a false theorem without naming an axiom. Several workers check with `--jobs`, with `--changed`, in the GitHub Action, and in the library with `Threads`. The file has to be made for it: with 1.4 million terms or more, and none of them in its last 64 KB. Lean's own exporter can write files that end like that, so a Lean project may be made for it as well; we have not built one. One worker refuses the file, and `diesis` in a project folder is not affected. [How it happened](https://github.com/michaelreaton/Diesis/blob/v2.2.0/docs/changes.md#changes-in-220)

**If you prove C# methods:** in eleven cases a proof could say something false about the method. Most need unusual code, such as an object that another method keeps before its constructor ends, or a `readonly` array that is written through a span. [The list](https://github.com/michaelreaton/Diesis/blob/v2.2.0/docs/changes.md#changes-in-220) says which. Two more are known and not repaired yet: two types with one name in two libraries ([259](https://github.com/michaelreaton/Diesis/issues/259)), and a constructor that hands on a reference to its `readonly` field together with the object ([260](https://github.com/michaelreaton/Diesis/issues/260)). A proof of a method that writes to a dictionary from somewhere else has a new condition, and the test `CodeProofs` names the methods that you have to state again.

**Diesis can read more C#.** 47,873 of 202,185 methods in 99 public .NET libraries have a model now, 24 %. With 2.1.1 it was 39,636. New are `float`, more of texts, objects that keep an array or a list, `catch when`, loops in static constructors, and more. [The progress report](https://github.com/michaelreaton/Diesis/blob/v2.2.0/proving/docs/progress.md) shows how far we are and what comes next.

**More claims are proved without help.** The new tactic `by_its_walk` goes through a method in the order in which it runs, and finds by itself what holds before every round of a loop. It proves 393 of 500 true claims about public libraries that we work with, and 74 of 113 others that we had kept aside.

**The kernel is faster again.** The native build takes 6.7% fewer instructions than 2.1.0 on Mathlib with eight workers. In eight pairs of runs on a busy machine it was faster in six, with a median of 32.3 s after 40.3 s.

**Diesis Largo**, our checker with a proof of consistency in Lean, accepts all of Mathlib now, in 43 minutes, and gives the right answer for 551 of 564 tests of the Lean Kernel Arena. The other 13 it declines.

**New:** `diesis --changed-tests` runs only the tests that a change can reach, and `diesis --slow-tests` says for each slow test whether a proof could take its place. Neither needs a proof.

[Measurement notes](https://github.com/michaelreaton/Diesis/blob/v2.2.0/docs/performance.md#changes-for-220) · [All changes](https://github.com/michaelreaton/Diesis/blob/v2.2.0/docs/changes.md#changes-in-220)

