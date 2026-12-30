---
title: Featureflip Flag Cleanup
date: 2026-12-30 17:56:50 +00:00
tags:
  - canopy-labs
  - GitHub Actions
draft: false
repo: https://github.com/canopy-labs/featureflip-flag-cleanup-action
marketplace: https://github.com/marketplace/actions/featureflip-flag-cleanup
version: v2.33.0
dependentsNumber: "?"
actionType: Docker
---


Version updated for **https://github.com/canopy-labs/featureflip-flag-cleanup-action** to version **v2.33.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/featureflip-flag-cleanup) to find the latest changes.

## What's Changed

### Changed

- **The pull request names every test deleted for a mock of the removed value.**
  The list stopped at 20. A Python test class deleted whole has a
  list of its own: the class, its file, each of its tests once, which of them set
  the kept value, and the tests it inherited. A list too long for a pull request
  says how many tests are missing, and a description longer than GitHub accepts
  is cut with a note rather than refused.

### Fixed

- C#: a test class deriving from a generic base with a `where` constraint, or from a base that is
  given constructor arguments, is no longer read as deriving from an unknown class, so an any-key Moq
  setup no longer refuses the flag there. The base lists of a `partial` test class's other parts are
  read too, and a class head split across `#if` branches that cannot be read refuses the flag instead
  of being folded past.

Check removals already merged in C# where a Moq test class splits its class line across `#if`
branches, or lists its base class on another part of a `partial` class: an any-key setup there may
still answer the removed read, or a `VerifyAll` may now fail.
- C#: folding a `ref` conditional (`ref int r = ref (flag ? ref a : ref b);`) keeps the surviving
  operand on its own (`ref int r = ref a;`) instead of leaving a doubled or stray `ref` that does not
  compile. A comment inside the folded conditional goes with it.

Check removals already merged in C#: look for a `ref` that lost its conditional and was left
beside another one (`ref (ref a)`, `ref ref a`) or before a plain value (`int v = ref a;`,
`(ref a)++`, `Read(ref a)`). None of these compile. Delete the extra `ref`.
- TypeScript and JavaScript: a function with an empty body, such as the no-op `isEnabled: function (key) {}` of a test mock that a spy replaces, no longer counts as a declaration that could be async, so it no longer refuses every flag read through that name. A body with any statement in it, or one with a declared type, a cast, a JSDoc type or a decorator, still counts.
- **PHP:** a file holding a nowdoc whose closing word is followed by a
  concatenation (`PROMPT.$this->extra();`, `PROMPT . 'y'`) is no longer refused
  as unparsable. Before, its flag reads stayed, and a flag held by a feature
  class was not removed anywhere when such a file might name the class.
- **PHP:** a file using PHP 8.5's `clone($x, ['a' => 1])` is no longer refused.
- **PHP:** a test that switches a Laravel Pennant class-based feature with
  `Feature::deactivate(Voucher::class)` is now handled like one that names the
  key as a string. Before, the reads were folded and the test stayed, so it
  failed. A test of the removed branch is deleted and listed, a line setting
  the kept value goes, and the feature class goes with them when nothing else
  names it. The same holds for a key held in a constant or an enum case of
  another file.
- **PHP:** `Feature::define('key', true)` in a test, setting the kept value, is
  removed like `Feature::activate('key')`.
- **PHP:** a line in a kept test that still sets a Pennant feature to the removed
  value (`Feature::define('key', false)`, `Feature::for($user)->deactivate('key')`)
  is now listed in the pull request, with its file and line, among the tests that
  may now fail.
- **PHP:** a test line that sets a Pennant feature to the kept value now stays
  while anything outside such test lines still names the flag, for a key spelled
  as a string too: a read that was not folded, a view. Before, the
  line went and the test ran with the feature's default.
- **PHP:** a test that turns the flag on for one user with
  `Feature::for($user)->activate(...)` is no longer deleted because the flag is
  switched off for everyone else in it or in its `setUp`/`beforeEach`.
- **PHP:** a feature class whose qualified name stands in a single-quoted string
  with escaped backslashes (`'App\\Features\\Voucher'`) is kept.

Check removals already merged in PHP projects that use Laravel Pennant: run the tests that switched
the removed feature by its class or by a constant, because they may have stayed and now fail. Look
for a deleted test that turned the flag on for one user only
(`Feature::for($user)->activate(...)`), and for a deleted feature class that a string still names.
- **PHP:** a flag whose tests stub it by calling the real method on a mock no
  longer fails with "syntactically incorrect source code". This covers Prophecy
  and PhpSpec (`$flags->isOn('key')->willReturn(true)`), Phake
  (`Phake::when($flags)->isOn('key')->thenReturn(true)`) and Mockery's
  `allows()` and `expects()`. A test stubbing the removed value is deleted and
  listed, a stub of the kept value or a verification of the read is removed. A
  stub whose value cannot be read refuses the flag and names the line.
- **PHP:** a mock expectation of a call your code only made on the way to the
  flag's read (`$flags->setUser($user)->shouldBeCalled()`) is listed in the pull
  request among the tests that may now fail. So is a test that lost a mock's line
  while something else still names the flag, or whose mock expected the read
  without answering it.
- **Python: a test class pinned to the removed value is no longer kept because
  an unrelated test has the same name as one of its tests.** With
  `@override_switch("k", active=False)` on a class, a `def test_enforce_2fa` in
  any other class used to count as a use of the class's own `test_enforce_2fa`,
  and the flag was refused. It counts now only when that other class may inherit
  from the pinned one. A call, an import, a string, a comment or a CI file naming
  the test still keeps a class with a test that pins the kept value.
- **Python: a wrapper that calls django-waffle or PostHog through its import no
  longer stops a removal.** `def switch_is_active(name): return
  waffle.switch_is_active(name)` used to refuse every flag, as did the same
  helper written with `from waffle import switch_is_active as …` or
  `posthog.feature_enabled(flag, user_id)`. The call now counts as the read it
  is, when the name provably comes from that package.
- **Python: a helper registered for templates no longer stops a removal.**
  django-jinja's `@library.global_function` and Django's `@register.simple_tag`
  (and both libraries' `filter`) hand the function back unchanged, so they no
  longer count as a decorator that may change the key.
- **Python: a test that patches `waffle.flag_is_active` no longer stops the
  removal of a flag read only by `waffle.switch_is_active`.** A patch counts
  only against reads that can run what it replaces.
- **Python: `trusted-accessors` sees two more ways a name is rebound.** After
  `import flags`, a call on `flags` was read as that import even when `from
  .compat import flags` or `with load() as flags:` bound the name again where the
  call sees it. It is now left unresolved. A relative import of the same module
  is no second binding.
- **Python: every accessor a `mock.patch.multiple` replaces is judged.** Only the
  first one was, so a test pinning a second accessor to the removed value could
  be left failing.

Check removals already merged in Python where a test used `mock.patch.multiple` on several accessors
(it may still pin the removed value and fail), or where `trusted-accessors` named a module whose
name the file binds a second time.

## Using this release

```yaml
      - uses: canopy-labs/featureflip-flag-cleanup-action@v2.33.0
```

Pinned image: `ghcr.io/canopy-labs/featureflip-flag-cleanup-action@sha256:13f167b5f41d10bd897b9b48a791a2aff967b40673e92bedc5df9bf66432a66d`

`@v2` tracks the newest v2 release.

