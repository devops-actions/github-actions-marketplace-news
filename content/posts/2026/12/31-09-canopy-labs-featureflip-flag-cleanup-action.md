---
title: Featureflip Flag Cleanup
date: 2026-12-31 09:08:18 +00:00
tags:
  - canopy-labs
  - GitHub Actions
draft: false
repo: https://github.com/canopy-labs/featureflip-flag-cleanup-action
marketplace: https://github.com/marketplace/actions/featureflip-flag-cleanup
version: v2.34.0
dependentsNumber: "?"
actionType: Docker
---


Version updated for **https://github.com/canopy-labs/featureflip-flag-cleanup-action** to version **v2.34.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/featureflip-flag-cleanup) to find the latest changes.

## What's Changed

### Fixed

- Java, Kotlin, C#, Swift, Python, Ruby, PHP and Dart: a removed read took its other arguments with it, including ones that did something. An assignment, `++`, `--`, `await`, `yield` or C# `out` in an argument (`client.isEnabled("key", i++)`) now refuses the flag and names the line. A call or `new` in an argument still goes with the read, and the pull request now names each one with its file and line, unless it is listed in `side-effect-free-calls`. A Swift `&value` handed to the read is named too. A read whose own value is dropped, handed a call listed in `side-effect-free-calls`, now folds. A condition that the rewrite only rewrote no longer counts as removed when deciding which arm never ran.

  Check removals already merged: look for a deleted flag read with an argument beside the key that called, assigned or awaited something. If that did more than build the evaluation context, put it back as a statement of its own.
- Java, Kotlin, C#, Go, Swift, Python, Ruby, PHP and Dart: a flag read that is handed a function (a lambda, a closure, a
  trailing lambda or block, a method reference, a callback object) is no longer folded, which removed the call and with
  it everything the function did. The flag is refused and the line named. A Kotlin read with a trailing lambda was
  rewritten to code that does not compile. A read whose value is plainly left behind is also refused when it is handed an argument
  that cannot be shown not to be a function. **Check removals already merged** for reads of the removed flag that took a
  function.
- TypeScript and JavaScript: a removed read took its other arguments with it, including ones that did something. An assignment, `++`, `--`, `await`, `yield` or `delete` in an argument (`flags.isEnabled("key", i++)`) now refuses the flag and names the line. A call or `new` in an argument still goes with the read, and the pull request now names each one with its file and line, unless it is listed in `side-effect-free-calls`. A read whose own value is dropped still refuses when handed a call's result, which may be a callback, unless the call is named as one that builds the context (`getUser()`) or is listed there.

  Check removals already merged in TypeScript and JavaScript: look for a deleted flag read with an argument beside the key that called, assigned or awaited something. If that did more than build the evaluation context, put it back as a statement of its own.
- TypeScript and JavaScript: an empty method in a class whose header names a type (`implements Client`, `extends Base<Client>`, `@implements`) counts again as a declaration that could be async, since that type may give the method a Promise. Such a flag is refused unless something else shows that the read is synchronous.
- TypeScript and JavaScript: a read handed a callback (`flags.isEnabled("key", (on) => show(on))`, `new Promise((resolve) => flags.isEnabled("key", resolve))`, a callback in an options object) was folded like any other, so the callback never ran again and the promise never settled. The flag is now refused, naming the line. A function that is never given the answer, such as `unleash-client`'s fallback or a default like `() => false`, still folds, and so does a context that merely has methods. Where nothing used the read's own value, a value taken for the evaluation context by its name (`user`, `ctx`) folds and is listed in the pull request.

  Check removals already merged in TypeScript and JavaScript: look for a deleted flag read that passed a function, or an object holding one, beside the flag's key. If the function did something with the flag's value, put the call of the branch you kept back.
- **PHP:** a flag key held in a constant that a trait declares
  (`trait HasKeys { public const DELETION = 'account-deletion'; }`) is now
  followed through the classes using the trait. Reads through `Keys::DELETION`,
  and `self::`, `static::` or `parent::` in those classes, are removed with the
  constant. Before, the constant was deleted while those reads stayed, and PHP
  stopped with "Undefined constant". Nothing in the pull request said so.
- **PHP:** a run that would delete a constant the rewritten code still reads, for
  any reason, now refuses the flag and names the line. That includes a view
  reading `self::NAME` when the class or trait declaring it includes files.
- **PHP:** resolving key constants takes much less time in a large checkout.

Check removals already merged in PHP: look for a pull request that deleted a constant from a trait. If a class using that trait, or code naming such a class, still reads the constant (`Keys::DELETION`, `self::DELETION`), put the constant back or remove the read. Code that runs that line stops with "Undefined constant".
- **Python: a kept-value test is no longer deleted because its file mentions an
  imported name in a pattern or writes an attribute.** `case TestCase():`,
  `for home.x in …` and `home.x = 1` at module level counted as rebinding
  `TestCase` or `home`, so the class around the test could not be read.
- **Python: a base class that the module may rebind is no longer taken for the
  one it imports.** An assignment inside an `if`, `try`, `with`, loop or `match`,
  a `global` in a function, a walrus in a default or a base list, and a write of
  the name through `globals()` or `sys.modules[__name__]` count too.
- **The pull request describes deleted Python tests more exactly.** Tests bound
  by assignment (`test_b = _check`) are listed. A test that set the kept value,
  deleted from a class that stays, has a list of its own. A test that another
  definition of the same body still runs is no longer said to be deleted, and one
  whose other definition may not run is marked. A list cut for
  length says which inherited tests and base classes are missing.

Check removals already merged in Python: look for a pull request that deleted a test class or method in a module that assigns the name of its base class somewhere else, for example inside an `if`, a `try` or a function with `global`. If that test covered the branch you kept, put it back.

## Using this release

```yaml
      - uses: canopy-labs/featureflip-flag-cleanup-action@v2.34.0
```

Pinned image: `ghcr.io/canopy-labs/featureflip-flag-cleanup-action@sha256:4572786bd89ad5a3c7cceef27f7aa10b86637f54a707dc1cc3c281594bddb790`

`@v2` tracks the newest v2 release.

