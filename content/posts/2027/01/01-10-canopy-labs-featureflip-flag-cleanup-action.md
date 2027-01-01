---
title: Featureflip Flag Cleanup
date: 2027-01-01 10:02:30 +00:00
tags:
  - canopy-labs
  - GitHub Actions
draft: false
repo: https://github.com/canopy-labs/featureflip-flag-cleanup-action
marketplace: https://github.com/marketplace/actions/featureflip-flag-cleanup
version: v2.35.0
dependentsNumber: "?"
actionType: Docker
---


Version updated for **https://github.com/canopy-labs/featureflip-flag-cleanup-action** to version **v2.35.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/featureflip-flag-cleanup) to find the latest changes.

## What's Changed

### Added

- TypeScript: a flag read whose key is taken off a context object,
  `ax.features.enabled(ax.features.NewCheckout)`, is resolved to the enum entry
  when the object's declared type says `features` is `typeof Features`, alone or
  with other members (`typeof Features & { enabled(...): boolean }`). The type is
  taken at its word. The enum entry is kept.
- **Python:** an accessor written with the position of its key, `has[0]` included, is now taken at its word. A call with
  another flag's plain string in that position and no `*` or `**` no longer refuses the flag because a keyword beside it
  (`has("other-flag", actor=user)`) has a name that another file may bind to the key. A keyword that the file itself shows to
  be the key still refuses it. A plain `has` works as before, and the refusal now says that `has[0]` is the way out.
- Python: a flag read stored in an attribute (`self._is_enabled = is_enabled(user, "new_checkout")`) no longer refuses the
  flag. The read becomes the literal, the attribute and everything that uses it stay as written, and the pull request says
  the removal is partial and lists every use of the attribute, the tests and helpers that name the flag and so may now
  fail, and the test files that may rely on it. The flag is still refused, with the test named, when a test may expect the removed value of the attribute.

### Changed

- C#: when integration tests call an endpoint that goes with its gate, the refusal names the file and line of every such
  call and says what to do: delete those tests if they only check the removed behaviour, then run again. An address that
  may belong to another endpoint, or that no HTTP call is seen with, is listed separately, to be checked first. A test's
  call by absolute address on this machine (`http://localhost/orders/1/redirect`) refuses too. The endpoint used to be
  deleted without a word about that test.
- C#: a test fixture's line that turns the removed flag on is deleted in more cases. A read of another key's constant is
  recognised when several classes have a member of that name, and a call on a mock the test makes itself, a call handed
  a `Guid` and a `bool` property of the read's name no longer keep the flag. When one does, the refusal names the line.
- **Swift:** a flag that used to be removed can now be refused. This happens when a `switch` in a SwiftUI `body`, or in a
  closure or getter that may be a result builder, has a `case` that holds nothing but the removed branch
  (`case .home: if <read> { Banner() }`, with the flag served off). Such a `case` can neither be left empty nor take a
  `break`. The run then exits with code 1 and names the file: give the `case` another statement, or take the flag out of it by hand, and run
  again. Where the whole `switch` does nothing any more, it is removed.
- JavaScript: the refusal of a flag read whose accessor could be async no longer tells a `.js` file to declare `: boolean`, which is a syntax error there. It now says to return a comparison (`… === true`), and where the read resolves to an export it names the exact `trusted-accessors` entry to write (`src/lib/features#isOn`). An accessor that returns an array, a function or a class is told that this is not a boolean.
- TypeScript: a use of such an entry that is not a flag read (`console.log(ax.features.NewCheckout)`) is now listed in the
  pull request, as `console.log(Flags.NewCheckout)` always was. It used to go unnoticed.
- TypeScript: the entries of an `enum` of flag keys are taken to keep their
  values while the program runs. A script that loads a file by a name only the
  run knows (`require(path)`), and `Object.keys`, `Object.values` or
  `Object.entries` of the enum, no longer keep every read of its entries. A
  write that a file of the repository shows still does. `as const` objects and
  classes are judged as before.
- The pull request no longer says that every place listed for an enum entry or
  class attribute still evaluates the flag. Some only keep the entry, and a
  read can be missing from the list. Before you archive the flag, check each
  place, search for the entry's name and rewrite every read, then delete the entry.
- TypeScript: a use of an `enum` entry that is no flag read
  (`other(Flags.X)`, `case Flags.X:`) no longer keeps the flag reads beside it
  in the same file. They are removed, and the use stays and is listed for a person to
  check. In a test file, or beside a call that names the flag accessor directly
  in a form no rule rewrites, the reads are still kept.
- TypeScript and JavaScript: spreading an `enum` of flag keys into an object
  literal (`{ ...Flags, enabled }`) no longer keeps every read of its entries.
  The spread copies the values and hands nobody the enum. The entry itself is
  still left in place, and the pull request names the spread.
- A run takes less time, most of all in a TypeScript repository where many files import each other. What is removed does
  not change.
- TypeScript and JavaScript: fewer needless refusals. A file that holds the accessor's module in a local no longer keeps
  the flag because another function binds the same name. An import of an npm package called `sqlite`, `sea` or `test` is
  no longer taken for Node's own module, nor `.babelrc.bak` for a Babel config.
- Python: a wrapper is removed when its local has the name of the client's member
  (`client = {...}`, then `sdk.client.variation("k", client, False)`).
- **PHP:** when a constant's text is the flag's key, the files that only name a class
  holding it (`Page::class`) are counted in one row at the constant (`class-named`),
  not listed one by one. Every place that may read the constant by name is
  still listed.
- **All languages:** the pull request's list of tests that may now fail counts
  lines, since one line in a helper or a hook can belong to many tests. Such
  lines come first, so the cut at 20 does not hide them.
- **PHP:** Laravel Pennant's route middleware, `EnsureFeaturesAreActive::using('k')`, is
  removed from its route or group when the flag is served on (with `accessors: active`).
  When the flag is served off, it stays and is listed as a route gate, since the routes
  behind it are yours to delete. The string forms (`'features:k'`, by an alias your code
  maps to the middleware) are listed, on or off.
- **Python:** `accessors` that name one accessor with two positions, `[0]` among them (`has[0], has[1]`), now stop the run
  at start-up with an error. The `[0]` used to be ignored. Keep the position the function takes the key at.
- Python: the own tests of an accessor you list in `trusted-accessors` no longer refuse a flag stored in an attribute.
  Where the removal would stop at a file that tests only the accessor, the file is kept as written and the pull request
  lists it.
- TypeScript/JavaScript: a test that uses the shared GrowthBook client only with other flags' keys no longer keeps the
  flag. The flag is removed, the test is not changed, and the pull request names every such test, since it may now fail if
  it renders code that read the flag. This needs every key the test hands to the client to be shown to be another flag's, and the
  client to be the SDK's own; a mock that answers for every flag still refuses.

### Fixed

- C#: a gated controller or action is no longer kept because an Entity Framework Core model snapshot or migration has a
  navigation of the same name (`.WithMany("Versions")`, `b.Navigation("Versions")`).
- C#: an endpoint behind a removed flag no longer keeps the flag only because other code still reads it, or a comment
  spells its key. The line that turns the flag on in a test is deleted once nothing reads the flag in the finished result.
  Where other code reads the flag too, a line that turns the flag on refuses it and is named, together with any tests
  that call the deleted endpoint.
- C#: a file with Windows line endings keeps them when code behind an attribute gate is deleted from it,
  and each line of a file with mixed endings keeps its own.
- C#: the flag is refused, and that line kept, when a test looks at the calls a mock received (`ReceivedCalls()`) and the
  mock may be the one the flag is turned on for.
- C#: that line is no longer deleted when it is the whole body of an `if`, `else` or loop without braces, which made the
  next statement the body, or when its key is another constant of the same name, such as one a test project declares
  for itself. The flag is refused in both cases.

Check removals already merged in C#: look in the test files of a pull request that deleted a gated endpoint for a deleted line that turned the flag on (`IsEnabled(…).Returns(true)`). If an `if`, `else` or loop without braces stood above it, the next statement is now its body: put the braces back. If the line's key was a constant that the test project declares itself, restore the line.
- C#: a flag whose key constant is logged in the `catch` around its read
  (`_logger.LogWarning(ex, "Evaluating {Flag} failed", FlagKey)`) is no longer refused. The read is replaced by the value
  you keep, and the constant stays with the log line; the pull request lists the file among those that still reference
  the flag.
- C#: a key constant handed to an `ILogger` no longer refuses the flag because another program in the repository, one
  that no project builds together with it, reads flags by a variable key.
- C#: when the branch you keep logs the key constant and also holds a gate attribute with it
  (`app.MapGet("/a", [FeatureGate(FlagKey)] () => …)`), the flag is now refused. The gate used to be left there, still
  asking for a flag whose removal looked finished.
- C#: a refusal no longer names classes whose own constant of the same name (`FlagKey`) holds another flag's key.
- C#, TypeScript and JavaScript: a flag is no longer refused because Ruby code in the same repository calls `const_set` or
  `remove_const`.

Check removals already merged in C#: search for your gate attribute (such as `[FeatureGate(`) with the key or key constant of a removed flag. Take a gate that is left over off its endpoint before you archive the flag.
- C#: a Moq setup for any key could be removed when a base class of the test or its fixture was taken for another class of the same name: one named through a `using` alias or written with a namespace (`Vendor.MockFixture`), a name written with a `\u` escape, or a class head split by `#if` after `class`. Such a base now counts as one the checkout does not declare, so the flag is refused. A base class with an `allows ref struct` constraint no longer refuses the flag.

Check removals already merged in C#: look for a deleted Moq setup for any key (`Setup(… => ….IsEnabled(It.IsAny<string>()))`) in a test whose base class is named through a `using` alias or with its namespace. If other tests relied on it, put it back: without it the mock answers `false` for every flag.
- C#: a flag is no longer refused over a Moq setup that no `VerifyAll()` can fail on after the removal. That is a setup whose key is a parameter of its `[Theory]` when every row is an `[InlineData]` with a string literal and none names the flag, and a setup for any key that stands in another xUnit test than the file's `VerifyAll()` calls, when each test makes its own mock and hands it to no other code.
- C#: when a removal leaves a Moq setup unused that a `VerifyAll()` in another
  file (a helper, a teardown, your own `Mock<…>` class) may check, the pull
  request now names the setup and that line, instead of saying nothing.
- C#: a test file with Windows line endings is now checked for such setups like
  any other.
- Dart: a flag read through a map keyed by an enum entry (`_overrides[Flags.x] ?? true`) is no longer removed when your own code fills the map with the removed value in a less direct way: through a constant, a function, getter or method that only returns it, a field of the entry, `bool.parse('false')`, a comparison of literals or entries, an argument of `put` or `copyWith` that is no literal, an inverted or defaulted copy of a constant map, a loop over a list or records, a `Map<Flags, Object>` that is `.cast()`, or a callback no user starts (`onReady:`). Each place is listed. A bool map in a variable that is never read no longer blocks the flag.

Check removals already merged in Dart: if your accessor looks the flag up in a map with an enum entry as key, search for the places that fill that map. Where one gave the removed entry the value you did not keep, the code ran the deleted branch there: restore it, or remove that write if it was a leftover.
- **PHP:** a page that prints a function of yours that only returns the flag
  (`<?= newCheckout() ?>`) keeps the value, `<?= true ?>`. The call was deleted and
  left `<?=  ?>`, which PHP can't parse.
- **PHP, Dart:** a call of such a function whose result nobody uses is now removed as
  the whole body of an `if`, `else` or loop without braces too (`if ($x) newCheckout();`
  becomes `if ($x) { }`), and in Dart after a label or alone in a `case`, which gets
  `break;`. Such a call was kept, and the function with it.
- **Dart:** two or more such calls that are all a `case` holds are now replaced by a `break;` too.
  They were deleted, and the empty `case` ran the next one's body.

Check removals already merged in PHP: search your templates for the pattern `<\?=\s*(/\*.*?\*/\s*)?\?>`, which finds `<?=  ?>` and `<?= /* b */  ?>`, and put the value the flag was removed for, `true` or `false`, back in it. Look also for two spaces after `<?=`, as in `<?=  a() ?>`: the deleted call stood in front of `a()`, and its value is no longer printed.
- **Dart, Swift:** a `case` the removal leaves without a statement gets `break`. In Dart the empty `case` used to run the
  next one's body. In Swift the whole `case` was deleted, so its value went to `default`. A Swift `switch` left doing
  nothing is removed.

Check removals already merged in Dart: search for a `case` with nothing in it that stands right above another `case` or `default`. If a pull request emptied it, put `break;` in it.

Check removals already merged in Swift: search the diffs of the pull requests for a deleted line that starts with `case`. If its `switch` has a `default`, put the `case` back with `break`, or with `EmptyView()` in a SwiftUI `body`.
- **Kotlin:** a branch the removal keeps no longer takes the `else` of the `if` around it. `if (q) if (<read>) { if (r) a() } else b() else c()`
  became `if (q) if (r) a() else c()`, where `c()` runs in other cases than before. The kept branch now stays in braces.
- **Kotlin:** removing a statement without braces, such as a loop, whose body ends in `++`, `--` or `!!` no longer takes
  the next line with it (`if (<read>) for (i in list) n++`, with the flag served off).

Check removals already merged in Kotlin: search for two `if` on one line with an `else` behind them (`if \(.*\) if \(.*else`), and compare which `if` the `else` belonged to. In the diffs of the pull requests, look for a deleted line ending in `++`, `--` or `!!`: if the line below it was deleted too, put that one back.
- **Swift:** a flag read that is a statement of its own is deleted with its line
  (`flags.isOn("KEY")` alone on a line), unless something may use its value. It used to leave a bare `true` or `false`, which
  `swiftc` warns about.
- TypeScript and JavaScript: a `const` holding the flag was deleted although a direct `eval(…)` in its block read it by name, which then failed with a `ReferenceError`. The declaration now stays with its literal value (`const on = true;`), and its other uses are still replaced. `redis.eval(…)`, `window.eval(…)` and an `eval` elsewhere in the file change nothing. A use of the name inside a `with` statement that starts after the declaration, which may mean a member of the object, is no longer replaced.

Check removals already merged in TypeScript and JavaScript: search for `eval(` and `with (` in the files a pull request changed. If the text that runs there names a deleted `const`, put the declaration back with the kept value.
- TypeScript and JavaScript: a line that both reads and writes an enum of flag
  keys (`Object.assign(Flags, { X: typeof Flags })`) now keeps every read of its
  entries. The write could be missed behind the read.

Check removals already merged in TypeScript and JavaScript: search for `Object.assign(` with your enum of flag keys as its first argument. If the write gives an entry another key, a removed read of that entry was a read of that other flag: restore it.
- TypeScript and JavaScript: a Jest `moduleNameMapper` key with an escape, such as `'\\.svg$'` or `'\\.(css|less)$'`, was read as matching every package a test imports. With `isolated-test-mocks`, tests that cannot reach the flag were then listed for review all the same. The key is now read as the pattern it spells. One that cannot be read or checked safely still counts as matching.
- TypeScript and JavaScript: a constant several tests share that gives the flag the removed value (`const FLAGS_ON = { 'k': true }`, removed as off) was emptied without a word, and a test expecting the removed value stayed behind and failed. Every test that reads it is now judged: one whose own title says the flag is in the removed state is deleted and listed, provided the title speaks of no other flag and either spells the key or the constant sets no other key, and any other refuses the flag and is named. The same holds when the value is nested, spread, assigned in a `beforeEach`, returned by a function of the test file, or imported from a test helper.

Check removals already merged in TypeScript and JavaScript: look in changed test files for a constant that became empty (`= {}`) or lost the flag's key. A test that still uses it runs the kept branch now, whatever its title says: delete it if it was written for the removed one.
- A Python function in a file with stray carriage returns (`\r` without `\n`) is left alone where the lines can no longer
  be told apart. The removal could stop with an error there, or delete the line that sets the flag's variable and leave
  the variable in use.

Check removals already merged in Python: `grep -rlP '\r(?!$)' --include='*.py' .` lists the files with stray carriage returns. If a pull request changed one of them, look for a name that is used but no longer assigned.
- Java: replacing a conditional by its `null` arm could leave code that does not compile (`var x = null;`) or that calls another overload (`one(null)`). Where the place needs the type the conditional had, it is now written: `String x = null;`, or `(String) null`. Where the deleted arm does not show the type, the flag is refused and the line is named. This covers a lambda's result that later calls use, static imports, anonymous classes, generic calls, a conditional or `switch` beside a primitive, a `var` resource, and some JDK calls such as `new RuntimeException(…)` and `Logger.log`. SLF4J calls such as `log.info("x {}", null)` are not judged.

Check removals already merged in Java: search for a bare `null` argument (`(null)`, `, null)`) that a pull request put in the place of a conditional. If the method has overloads, compare which one is called now, and write the type in front: `(String) null`.
- Java: removing a conditional with two number types could change a result: `var n = flag ? k : 2.5` became `var n = k`, an `int`, so `n / 2` differed. The type is now kept (`double n = k;`, `(double) k`) where it matters, and the flag is refused where the other branch's type is not told and the place would show the difference. This also covers a literal in arithmetic passed to a `long` or `double` parameter, `size()` or `length()` of library types that do not count in `int` (and of a class extending one), and overloads inherited from a library class or written with varargs.

Check removals already merged in Java: look for a removed conditional whose two arms had different number types (`flag ? k : 2.5`, `flag ? count : total` with an `int` and a `long`, or `flag ? 'a' : i`). Where the kept arm is now divided, multiplied, printed, stored in a `var` or passed to an overloaded method, put the wider type in front: `(double) k`.
- Kotlin and Dart: removing a conditional could leave `val x = null` (`final x = null`), which has lost its type. Where the same file reads a member on the variable or assigns it, the type is now written if the removed branch shows it (a literal or an `as` cast), and otherwise the pull request names the variable: a Kotlin build may fail there, and a Dart call on it may throw when the program runs.
- Kotlin: the same goes for a variable whose type is needed through another variable, a generic result such as `listOf(x)[0].name`, a `for` loop, a function your checkout overloads (which could silently call another overload) or a read in another file.

Check removals already merged in Kotlin and Dart: search for `(val|var|final) \w+ = null;?$`. If a pull request put the `null` there and the variable is used further on, write the type (`val x: String? = null`, `final String? x = null`).
- TypeScript and JavaScript: a flag is refused when a file hands the accessor's module on beside a default value that
  names it (`const { a = flags } = options; register(flags)`), a type with a parameter of its name
  (`const f: (flags: string[]) => void = cb; register(flags)`) or a `switch` that declares the name. The flag used to be
  removed although that code may replace the accessor.
- C#: an indented file-based-app directive that holds `/*` (`  #:sdk … /*`) no longer hides the code after it from the
  checks on route reads.

Check removals already merged in TypeScript and JavaScript: search for code that hands the whole module of your flag function to another function (`import * as flags from …`, then `register(flags)`). If that function replaces the flag function while the program runs, compare the removed value with what it answered for that flag.

Check removals already merged in C#: only if a file-based app has an indented `#:` line that holds `/*`, look whether the code after that line still reads a route a pull request deleted.
- **PHP:** a `class_alias` whose names are the keys of an array written out in
  the same function, as in an autoloader for renamed classes
  (`if (isset($aliases[$class])) { class_alias($aliases[$class], $class); }`),
  no longer holds back every flag whose class or constant that file mentions.
  Only a flag whose class is one of the keys is.
- **PHP:** when a file may declare a second class or constant of the flag's
  name, the pull request now lists the line that causes it: the computed
  `class_alias` or `define` (`computed-name`), or the first line that cannot be
  parsed (`unparsed-file`). Before, it listed the first line mentioning the name,
  often a `use` of an unrelated class, as `unsupported-form`.
- **PHP, Dart:** a flag read that is a statement of its own (`$flags->isOn('KEY');`)
  is deleted with the statement. It used to leave a bare `true;` or `false;`, which
  Dart's analyzer and PHP's static analysers can report. An `if`, `else` or loop
  without braces keeps `{ }` as its body, and a Dart `case` keeps a `break;`, so
  that it doesn't run the next `case`. A value stays the literal: an argument, a
  `return`, the body of an arrow function, or what `<?= … ?>` prints.
- PHP: while a Laravel Pennant route middleware that asks for the flag stays, a
  test that sets the flag to the removed value is no longer deleted unless the
  run can prove that it asks for no page. The route still answers by the flag.
  The test is kept and listed among the tests that may now fail.
- PHP: where such a middleware is the flag's only use, the test lines that set
  the removed value are now listed too.

Check removals already merged in PHP: if a route still has `EnsureFeaturesAreActive::using(…)` for a removed flag, look for tests that the same pull request deleted, and restore those that ask for a page behind it.
- **PHP:** a loose comparison with the flag that is stored, returned or passed on stays
  true or false. For a flag served on, `$ok = $w == <read>;` became `$ok = $w;`, which
  holds `1`, `'yes'` or an array where your code had `true`. It is `$ok = (bool) $w;`
  now, and the same for `$w != <read>` with the flag served off. In an `if`, a loop or
  a full ternary it is still the bare `$w`, because only the truth of the value counts
  there.

Check removals already merged in PHP: look for a value that was `$x == <flag>` or `$x != <flag>` and is now a bare `$x` outside a condition. If it is compared strictly, encoded as JSON or returned as a `bool`, put `(bool)` in front of it.
- **PHP:** a test that sets a Laravel Pennant flag to the removed value is now
  deleted only when it is written for the removed state. Before, a test that
  would still pass could be deleted when an inner `beforeEach` turned the flag
  back on, when the kept value was set in an array (`Feature::activate(['a', 'b'])`),
  by a helper of your tests (also through other helpers) or a named dataset, after `Feature::purge()`,
  or when the test asserted something before it set the removed value, when `Feature` was a class of your own,
  when the class was no PHPUnit test case, or when your application code still
  read the flag in a form the run does not remove. Those tests now stay, and each
  line that sets the removed value is listed among the tests that may now fail, also
  one in a helper, a trait or a hook of `tests/Pest.php`.
- **PHP:** a test whose mock is said never to be asked (`shouldNotBeCalled()`,
  `shouldNotHaveReceived()`, `Phake::never()`) in a line of its own is no longer
  deleted for what the mock would answer.
- **PHP:** Pest tests with `->with(…)` or `->group(…)` after them are resolved like
  any other. An abstract base test class keeps its line that turns the flag off.
  `Feature::deactivate(['a', 'b'])` and
  `Feature::define('a', function () { return false; })` are listed too.

Check removals already merged in PHP: look for pull requests that deleted tests setting a Pennant flag, and restore a test that turned the flag back on in an inner hook, through a helper or with an array of keys.
- **PHP:** a Laravel Pennant feature class is no longer deleted while a route middleware
  may still ask for its flag: one that names it by string, or a use of the middleware the
  run cannot read (an alias registration, a derived class, a computed key), which is
  listed. Pennant then asked for a feature nothing defined, which could open or close the
  page.

Check removals already merged in PHP: search your routes for `EnsureFeaturesAreActive` and for your alias of it (`'features:`). If a pull request deleted the feature class of a key that stands there, remove the middleware or restore the class.
- **PHP:** a `(bool)` cast and a comparison with `true` or `false` stay where they
  stand in front of a short ternary, which hands out its condition's own value.
  Removing a flag there dropped it, so `(bool) $w ?: <read>` became `$w ?: true`,
  which gives `2` for `$w = 2` where your code gave `true`. The same happened to
  `$w == <read> ?: 3` and `$w == true && <read> ?: 3`, which became `$w ?: 3`, and
  `<read> && $w ?: 3` now becomes `(bool) $w ?: 3`. In an `if`, a loop or a full
  ternary the cast or comparison still goes, because only the truth of the value
  counts there.
- **PHP:** a file is no longer refused as unparsable for a typed constant named
  like a keyword (`const string DEFAULT = 'x'`), a named argument spelled like one
  (`f(list: $a)`, `f(include: $a)`), or PHP 8.5's `(void) f();`. Before, its flag
  reads stayed, and a flag held by a feature class was not removed anywhere when
  such a file might name the class.

Check removals already merged in PHP: look for a short ternary (`?:`) whose condition lost a `(bool)` cast, a comparison or an `&&`/`||` with the flag, and is now a bare value. If more than its truth is used, put `(bool)` or the comparison back.
- **PHP:** a view or file holding an XML declaration (`<?xml version="1.0"?>`, as
  in an RSS feed or a sitemap) no longer keeps a flag held by a feature class or a
  constant in place for spelling the short name of that class. The declaration is
  plain text to PHP.
- **Python:** a test that patches the flag accessor is now decided when the module that reads
  the flag names the key by a constant of its own (`KEY = "new-checkout"`,
  `is_enabled(KEY)`, or `Keys.CHECKOUT`). Until now such a test was left as it was and
  failed after the removal, with nothing reported.
- **Python:** a django-waffle test pin that names the flag through a constant
  (`@override_switch(KEY, active=False)`) is now treated like one that spells the
  key. Until now such a test was left as it was and failed once the branch was
  gone. The constant may be in the file, imported, or on a class; strings joined
  by `+`, plain f-strings and pins imported under another name are read too. When
  a pin may name the flag but the run cannot prove it, and it does not set the
  value the flag keeps, the flag is refused with the line named.
- **Python:** deleting a test of the removed branch no longer leaves another name
  for it behind. `test_b = test_a` raised `NameError` once `test_a` was gone, so the
  whole test file stopped importing. The line now goes with the test and is listed as
  a deleted test. When the test's name is used in any other way (called, passed to a
  decorator, put in a list, imported by another file, called by a subclass), the flag is refused with the
  line named.
- **Python:** a test that patches the flag accessor to the value you remove is now also found
  when it gets to the code another way, and the flag is refused with the test named. Until now
  each of these was left as it was and failed after the removal, with nothing reported:
  - the request is made by a helper, a fixture or a base class, in the test's file or another;
  - the client is imported under another name, returned by a fixture or a helper, or WebTest's
    `TestApp`;
  - the test finds the view at run time (`import_module`, `import_string`, `resolve`);
  - the patch is in `conftest.py`, in a helper, or in a base class of another file;
  - the module gets the accessor by a star import or a fallback `def`, defines it itself, looks
    it up on another module (`features.is_enabled(...)`) or imports it inside the function;
  - the patch target is built (`f"{MODULE}.is_enabled"`), an object handed to
    `patch.multiple`, or the names come from a dictionary (`patch.multiple("app.views", **FAKES)`).
- **Python:** a test is no longer deleted when a helper of another file sets the patched
  accessor's answer again (`views.is_enabled.return_value = True`), or when the test replaces it
  through the module's dictionary (`patch.dict(views.__dict__, {"is_enabled": ...})`). The flag
  is refused. **Check removals already merged** in Python: look for a deleted test that patched the
  accessor and called a helper which sets its answer again, or patched `views.__dict__`. If it checked
  the value you kept, put that part back.
- **Python:** the pull request now lists the tests that set the removed flag through a shared
  helper (`with feature({"new-checkout": False}):`) and don't plainly hand over the value you
  keep, since they may now fail. Until now nothing was said about them. This covers helpers that
  leave every flag a test doesn't name to the real accessor.
- **Python:** a test that patches the accessor with a function for another flag
  (`if name == "banner": return True`, else the real accessor) no longer refuses the flag.
- **Python:** a test that patches the accessor but provably runs nothing that reads the flag is no
  longer deleted; only its patch goes.
- **Python:** a class decorator patching the accessor to the value you keep no longer refuses the
  flag when none of its tests looks at the mock. The same goes for
  `patcher = patch(...)` in a test that only starts and stops it, and for a plain function
  (`patch.multiple(views, is_enabled=lambda *a: True)`) started in `setUp`.
- **Python:** a test that patches the flag accessor in a package's `__init__.py`
  (`@patch("app.views.is_enabled")` with the view in `app/views/__init__.py`) and
  makes a request through a test client now refuses the flag when it pins the
  removed value, as it does for a plain module. So does a patch in `setUp` or on the
  test class, when a test of that class (or of one in the file built on it) makes the
  request, and a patch in a fixture, a helper or another method, when any test of the
  file does. The refusal names that test and its line: the run cannot tell
  whether the page it asks for reads the flag. Until now such a test was left as
  it was and failed, with nothing reported. The same goes for a module whose accessor another
  file imports. In a repository with an `__init__.py` at its root, patches that name
  a module by its path from the root (`app.views.is_enabled`) are now judged too.
- **Python:** a patch that replaces the accessor itself (`new=lambda *a: True`,
  `patch("app.views.is_enabled", lambda *a: True)`, `new=mock.Mock(return_value=True)`,
  `new=fake` or `side_effect=fake` with a one-line function of the file) no longer stops the
  removal when it answers the value you keep. One that answers the removed value still does.
- **Python:** a test that patches the flag accessor and sets its answer again through the
  patched name (`views.is_enabled.return_value = True`, `.side_effect = ...`,
  `.configure_mock(...)`, `views.is_enabled = other`) is no longer deleted; the flag is
  refused and the test named. **Check removals already merged** in Python: look for a deleted
  test that patched the accessor with `return_value=` and then set it again that way. If it
  also checked the value you kept, put that part back.
- **Python:** a flag stored in a private attribute (`self._enabled = <read>`) is now removed
  also when that assignment is all its method does. The reads become the value you keep and
  `pass` takes the assignment's place. Until now the flag was refused.
- **Python:** a test that puts its own function in the place of the one reading the flag, by an
  assignment (`features.has = lambda *a: False`, `client.has = ...`, `setattr(...)`, in the test, a fixture, a helper or
  `setUp`), is no longer left failing without a word. A test whose every assertion only holds with
  the removed value is deleted and listed. One where such an assertion stands beside something else
  refuses the flag, naming the test and the assertion. One that uses code reading the flag, but
  whose result can't be worked out, stays, and the pull request lists it as one that may now fail.
- With a declared accessor, flag map or negated accessor, the checks that run after the flag's reads are replaced saw only your own read names, not the SDK's. A Java test stubbing the removed value for any key could then stay, and the test would run the removed branch without saying so.

Check removals already merged in Java: if your repository sets `accessors` and you merged a Java removal, look for a test that still stubs an SDK read for any key (`when(client.boolVariation(any(), any(), any()))`) with the removed value.
- Ruby: a test or a hook that is all of a one-line method (`def self.shows(t) = it(t) { … }`) is replaced by `nil`. It used
  to be cut out, and what was left, `def self.shows(t) =`, took the `before` block below it as its body, so no test of the
  file ran any more, without an error. The same goes for one right of `&&` or `||`. One whose value is used in another way
  (`x = it("…") { … }`) stays, and the pull request lists it.
- Ruby: the text of a heredoc title (`it(<<~TITLE) { … }`) is deleted with its test. It used to stay behind as code, and
  the file no longer loaded.

Check removals already merged in Ruby: search your specs for a line that ends in `=`, `&&` or `||` where a test stood (`def self.shows(t) =`). Put `nil` behind it, and check that the number of examples RSpec reports for the file is right again.
- **Ruby:** deleting a Minitest test of the removed branch no longer leaves another name for
  it behind. `alias_method :test_b, :test_a` raised `NameError` once `test_a` was gone, so
  none of the file's tests ran. The line now goes with the test and is listed as a deleted
  test. When the test's name is used in any other way (called, called through `send` or
  `super`, made private, used by a mixin or a subclass in another file), the flag is refused
  with the line named.
- **Ruby:** a spec that still passes is no longer deleted when a hook turns the flag to the
  value you remove and the test turns it back through a helper, in a nested group's hook, in a
  shared context of the same file, in a `subject` or in a `let` it defines again, or when the hook has a filter
  (`before(:each, :js)`) and may not run for the test. The same goes for tests defined with
  `it_behaves_like`, `include_examples`, `its`, `focus` or a macro.
- **Ruby:** the pull request now lists every spec left in place that may have run with the
  removed value and so may fail: under a `prepend_before`, `append_before` or `around`, a pin in
  a `let!`, a helper, a method named by `setup :name`, an `if` or a block, and a test whose last line or `ensure` only puts the
  flag back. Until now these were left without a word. More than five tests under one hook are
  one entry with their lines.
- **Ruby:** the tests under a one-line `def setup = Flipper.disable(:k)` are now deleted with it,
  as they were when it takes several lines.

Check removals already merged in Ruby: look for pull requests that deleted specs under a hook with `Flipper.disable` or `Flipper.enable`. Restore a spec that turned the flag back in a nested group, through a helper, a `let` or a `subject`, or whose hook had a filter such as `:js`.
- Ruby: a Minitest test written as `define_method(:test_a) do … end` is decided like `def test_a`: one that covers the removed
  branch is deleted and listed, with a line that only gives it another name, and any other use of its name refuses the flag.
  It used to stay and fail afterwards, and the pull request did not mention it.
- Ruby: where a Minitest class makes several tests with one `define_method("test_#{kind}")` and one may run with the removed
  value, the flag is refused and the line is named. Such a test used to stay and fail. Where a later line sets the kept value
  again, the flag is removed and the pull request lists the line. Where the code does not say that the
  method is a test (`define_method(name)`), it stays and the pull request lists its line. A class's own `test` macro does not count: each call of it is decided. An emptied `define_method(:test_a)` is listed like an emptied `def`.
- TypeScript and JavaScript: titles are read more strictly before a test that
  sets no value for the flag is deleted. Titles such as `other-flag on, my-flag
  ignored`, `unless my-flag is on`, `my-flag is off for guests and on for
  members` or `my-flag disabled button has a tooltip` no longer delete their
  test, and it is named in the pull request instead. Titles are read by lists of
  words, so one can still be misread: look through the list of deleted tests.
- A `describe` deleted on its title goes only when no title inside it speaks of
  another state, also without the key (`when it is on`) or through a table, loop
  or template.
- The pull request lists the tests that went with a deleted `describe` under
  it, and no longer counts the `describe` itself as a test.
- The pull request no longer says that nothing can break in a test file whose
  titles may describe the removed branch.

Check removals already merged in TypeScript and JavaScript: go through the tests listed as deleted in earlier pull requests. Restore one whose title names another flag, holds `unless`, speaks of both states, or only has a word such as `disabled` beside the key, if it covered the behaviour you kept.

## Using this release

```yaml
      - uses: canopy-labs/featureflip-flag-cleanup-action@v2.35.0
```

Pinned image: `ghcr.io/canopy-labs/featureflip-flag-cleanup-action@sha256:bd1bca2e977acf05560bc9acfc05946988b50fda45754fb62633b7b1de253d36`

`@v2` tracks the newest v2 release.

