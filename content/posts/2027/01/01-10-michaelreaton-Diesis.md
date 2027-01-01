---
title: Check Lean proofs with Diesis
date: 2027-01-01 10:58:23 +00:00
tags:
  - michaelreaton
  - GitHub Actions
draft: false
repo: https://github.com/michaelreaton/Diesis
marketplace: https://github.com/marketplace/actions/check-lean-proofs-with-diesis
version: v2.3.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Diesis is an automated tool designed to verify the correctness of C# methods by generating proofs that ensure all possible inputs are handled correctly. It uses Lean 4 as its underlying proof checker, which can also be used independently to check mathematical propositions in Lean. Diesis automates the process of testing and verifying code, helping developers identify and fix bugs more efficiently.
---


Version updated for **https://github.com/michaelreaton/Diesis** to version **v2.3.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/check-lean-proofs-with-diesis) to find the latest changes.

## Action Summary

Diesis is an automated tool designed to verify the correctness of C# methods by generating proofs that ensure all possible inputs are handled correctly. It uses Lean 4 as its underlying proof checker, which can also be used independently to check mathematical propositions in Lean. Diesis automates the process of testing and verifying code, helping developers identify and fix bugs more efficiently.

## What's Changed

**Please update if you prove C# methods.** This version repairs models of C# methods that did not say what .NET does, and old tests that were called replaced although no proof spoke about all that they use. 2.2.0 named the first two of these as known. We and our reviewers found the others beside them. No user has reported one, and each has a test that fails without its repair. [The list](https://github.com/michaelreaton/Diesis/blob/v2.3.0/docs/changes.md#changes-in-230) has all of them. The three that matter most:

- **Two types with one name** ([259](https://github.com/michaelreaton/Diesis/issues/259)). Two libraries of a program can each have a type `Level`, made of other numbers. Diesis compared types by their text. Now it asks in which library a type is defined, and where.
- **A `readonly` field that a constructor hands on by `ref` or `out`, together with its object** ([260](https://github.com/michaelreaton/Diesis/issues/260)). The theorem about such a method has a new condition, and the test `CodeProofs` names the methods that you have to state again.
- **An old test with an object whose class its code does not name** ([271](https://github.com/michaelreaton/Diesis/issues/271)). Such a test could leave although no proof said anything about the method that it calls. Now it stays, and the message names the method that is missing. A few ways are left in which `Check` can still miss one. The list of changes names them, and `CheckByRunning` sees what runs there. The next version goes by a stricter rule.

**Lean 4.33.1, 4.34.0 and 4.34.1** are supported, beside 4.35.0 to 4.38.0-rc1.

**`diesis --propose` finds more bugs in methods with texts** ([263](https://github.com/michaelreaton/Diesis/issues/263)). It joins the texts that the code names and puts characters in front of them, and so finds `"/.invoice.pdf"` against the claim that such a name has no `/`. Beneath the first example against a claim about your code, it asks you to name Diesis where you report or repair the bug. That is a request and not a condition.

**Diesis Largo**, our checker with a proof of consistency in Lean, accepts all of Mathlib in 32 minutes. With 2.2.0 it took 47. What it proves is the same, and so are its answers for the tests of the Lean Kernel Arena: 551 of 564 right, 13 declined, none wrong.

**How much C# it reads.** 47,844 of 202,185 methods in 99 public .NET libraries have a model. That is 29 fewer than with 2.2.0, because we took models away that could not be known to be right. [The progress report](https://github.com/michaelreaton/Diesis/blob/v2.3.0/proving/docs/progress.md) shows what comes next: a model for every method, which says by name what it does not know.

[All changes](https://github.com/michaelreaton/Diesis/blob/v2.3.0/docs/changes.md#changes-in-230)

