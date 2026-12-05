---
title: Modelpin
date: 2026-12-05 22:43:24 +00:00
tags:
  - samarthputhraya
  - GitHub Actions
draft: false
repo: https://github.com/samarthputhraya/Modelpin
marketplace: https://github.com/marketplace/actions/modelpin
version: v0.5.8
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **Summary:** Modelpin is a tool that automatically checks for behavioral changes in language models when they are updated. It compares the behavior of a model with its previous versions by running scenarios multiple times and identifying significant changes that affect real user interactions, helping developers detect and resolve issues before they impact users. The action supports various providers, including OpenAI, Anthropic, and Google's AI services, and ensures that teams have visibility into model retirement dates and successor models for informed decision-making.
---


Version updated for **https://github.com/samarthputhraya/Modelpin** to version **v0.5.8**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/modelpin) to find the latest changes.

## Action Summary

**Summary:** Modelpin is a tool that automatically checks for behavioral changes in language models when they are updated. It compares the behavior of a model with its previous versions by running scenarios multiple times and identifying significant changes that affect real user interactions, helping developers detect and resolve issues before they impact users. The action supports various providers, including OpenAI, Anthropic, and Google's AI services, and ensures that teams have visibility into model retirement dates and successor models for informed decision-making.

## What's Changed


### Changed

- **The argument check's published false-positive price is re-measured under the current
  engine.** `docs/fp-measurement.md` quoted the offline pricing of 2026-08-25, which predates
  the 2026-09-16 change to how `--match subset` is scored and was never re-run. Re-run offline
  with the same command (same-model resampling, the argument check alone), the worst of its 48
  cells is 6.89% of scored trials (was 4.18%), 33 cells are non-zero (was 26), and the worst
  under `strict`, the default, is 4.02%. The worst cell fired less often than before (50 of
  3,000 replicates, was 66) but on fewer scored trials (726, was 1,580). This entry changes no
  code: the check is still advisory, and can mark a scenario as a minor change but never fails
  a build on its own. The new artifact is `examples/calibration/results/arg-gate-price.json`;
  the 2026-08-25 one is beside it, dated.
- **`modelpin watch` knows six more models.** Claude 3.7 Sonnet
  (`claude-3-7-sonnet-20250219`), Claude 3.5 Haiku (`claude-3-5-haiku-20241022`) and Claude 3
  Haiku (`claude-3-haiku-20240307`), all retired, and Gemini 4 Neon, Carbon and Argon
  (`gemini-4-neon`, `gemini-4-carbon`, `gemini-4-argon`). Neon and Carbon are active; Argon
  is deprecated (see below). Each used to be reported as unknown. So did `gpt-image-2-2026-04-21`, the dated snapshot that OpenAI's
  deprecations page lists beside `gpt-image-2`. It is now an alias of `gpt-image-2`, with the
  same 10 Feb 2027 shutdown.
- **The registry was re-read on 27 Nov 2026.** For 60 entries, the retirement date, the notice
  date where the page states one, and the replacement are unchanged on the OpenAI, Anthropic
  and Vertex AI pages. `gemini-3.7-flash` now names the Vertex AI page its retirement date
  comes from.
- **The registry was re-read on 3 Dec 2026.** OpenAI now names `gpt-6.2-sol` as the replacement
  for `gpt-5`, `o3` and `gpt-5.1` (and, with `reasoning.mode: pro` in the Responses API, for
  `gpt-5-pro` and `o3-pro`); `gpt-6.2-sol` is now in the registry. `claude-sonnet-4-5-20250929`
  is listed as retired (30 Nov 2026). `gemini-4-argon` is deprecated on the Gemini API: from
  15 Dec 2026 Google routes its requests to `gemini-4-carbon`; Vertex AI announces no retirement
  date. The registry's other Gemini API entries were not re-read.
- **The report now says when the semantic judge gave no clear verdict.** The judge reads a reply
  with no verdict as "same meaning", so a judge outage cannot fail every build. That covers an
  empty or filtered reply, a refusal, unreadable text, or a reply whose verdicts contradict
  each other and end on "same". That rule is unchanged, and so are the verdicts and exit codes.
  The PR comment no longer prints "looks safe to adopt" over such a run. The migration report
  now names the scenarios and counts the judge's unclear replies on every run, and says the
  new model is not cleared on meaning there. The PR comment, the console and the published
  Report do the same on a run where no scenario regressed, changed or went unmeasured.
- **`modelpin watch` shell-quotes the model id and the provider in its suggested command**
  when they have characters a shell would read. Real names print unchanged.
- **`modelpin check` names baselined scenarios that are missing from the run.** A scenario
  that is in the baseline but not in this run's scenarios, because its file was deleted or
  moved out of the scenarios directory or its id changed, was never checked, and nothing said
  so. The console names those scenarios. On a run where nothing changed, the PR comment also
  names them and withholds "looks safe to adopt"; on a run with a regression, a minor change
  or an unmeasured scenario it does not name them yet. The exit code is unchanged.
- **`runs` has a ceiling of 100**, in `modelpin.yaml` and on `--runs`. Every run is a paid
  call on your key; a larger value is refused at once, before anything is planned.
- **`modelpin watch` says where the 14 January 2027 date for the undated `gpt-4o`, `gpt-4o-mini`,
  `gpt-4.1` and `gpt-4.1-mini` comes from.** OpenAI's deprecations page gives that date only for
  their dated snapshots, and the registry had applied it to the undated ids too. The note on each
  now quotes the `shutdown_date` OpenAI's Models API returned for the undated id itself on
  29 November 2026: 14 January 2027 for all four. The dates are unchanged.
- **The Action's PR comment:**
  - It updates only the bot's own comment for the same job (from, to, working directory), so
    two jobs on one pull request keep two comments. A comment from an earlier version is
    reused once.
  - A report too long for a comment is cut to fit and says so.
  - A post GitHub rejects replaces the earlier report with a notice, instead of leaving it in
    place.
  - The comment names the commit it ran on.
- **Exit 1 with no report:** when `mp check` exits 1 without writing a report, the Action now
  says no verdict is shown and points to the log, instead of announcing a behavioral regression.
  The exit code is passed on unchanged.
- **Workflow commands:** they are turned off while `mp` runs, so text in Modelpin's output
  cannot add annotations or masks to the job log.
- **`working-directory`:** a value with a line break stops the run with exit 4.

### Fixed

- **`modelpin watch --registry` refuses a file it would misread, instead of clearing a model.**
  A key the registry does not have was dropped, so an entry with `retire_at` (for
  `retired_at`) loaded with no shutdown date and `watch` exited 0 where the right spelling
  exits 1. A file of a newer `schema` loaded as if it were this version's, and `--json`
  reported this version's schema number. And when an earlier entry's alias was a later
  entry's id, the lookup stopped at the alias and never read the later entry's dates. Each is
  now a registry error (exit 4) that names the key (and, when one is close, the spelling it
  may have meant), the schema, or the name claimed twice. Also refused now: any other key an
  entry does not have, including a comment key such as `_comment` (free text belongs in
  `notes`), a `schema` that is not an integer (`"2"`, `2.0`) or is spelt `Schema`, and an id
  or alias listed by two entries in either order. A lookup also prefers an exact id to an
  alias. The shipped registry is unchanged and passes every check; a file without `schema`,
  or with a lower number, still loads.
- **Two model ids that share a baseline file can no longer overwrite or stand in for each
  other.** A baseline's file name replaces characters such as `/` with `_`, and Windows and
  macOS ignore case in file names by default, so ids like `openai/model` and `openai_model`,
  or `Demo-Model-V1` and `demo-model-v1`, map to one file. Recording the second replaced the
  first's runs, and `modelpin check` from the first then compared against the second model's
  runs, so its verdict was about the wrong pair of models and could be wrong either way: in
  the offline demo it printed "unchanged" and exited 0 where the right answer was a
  regression, and a model checked against itself showed a regression. Checking from an id
  that was never recorded loaded the other model's runs instead of saying there was no
  baseline. Each file records the model id it was recorded under. `modelpin baseline` now
  refuses, before replaying anything, to replace another model's file (exit 4, nothing is
  written), and `modelpin check` refuses to compare against one (exit 3); both say to use
  the id exactly as recorded or another `--store-dir`. This also refuses a baseline file you
  renamed or copied to another id's name: set its `"model_id"` to that id. A file with no
  `"model_id"` is read as before. File names are unchanged.
- **`migration-report.md` names baselined scenarios missing from the run.** When a scenario
  recorded in the baseline was not in the run (its file was deleted or moved out of the
  scenarios directory, or its id changed), the migration report never mentioned it, and on an
  otherwise clean run that a judge checked it said switching "looks safe". It now lists them
  under what the check did not cover, and unless another scenario regressed it says the new
  model is not cleared yet. The pull-request comment still names them only on a run where
  nothing changed, under a header that can read "no behavioral change"; that is not fixed
  here.
- **A change exactly at a check's minimum size counts, as documented.** The refusal, judge,
  tool-call and argument checks each require a minimum size of change (for example 0.5 for the
  judge), and meeting it exactly counts. But each size is computed from rates in floating
  point, so an exact one could read just under it: at 10 runs a side, the judge seeing a difference on
  7 runs against 2 is a rise of `0.7 - 0.2 = 0.49999999999999994`, and a change with an
  exact p-value of 0.035 was reported as unchanged, exit 0. Refusals rising from 5 to 22 of
  50 read as 0.33999999999999997 against 0.34. The comparison now allows for that rounding.
  Nothing changes at 8 runs a side or fewer, which includes the default of 5, and every
  committed comparison gives the same result. With more runs, these cases now fail the build
  as documented, so a comparison of a model with itself fails slightly more often: the worst
  case we found, 14 stored runs against 7, fails 2.1% of the time instead of 1.4%. The
  advisory argument check now also flags arguments that no run has in common at 22 or more
  runs a side.
- **`modelpin report` no longer loses the whole run when the semantic judge fails on one
  scenario.** A failed judge call, such as a rate limit that outlasted the provider SDK's
  automatic retries, stopped the command with a traceback and exit 1, and no Report was
  written, so every replay already paid for was lost. That scenario is now skipped, as a
  scenario whose replay fails already was: the console names it, and the Report lists it under
  "Skipped scenarios" and leaves it out of the verdict counts. If no scenario completes, the
  command stops with exit 4 and writes no Report, as it already did when every replay failed.
  `modelpin check` already carried on past a failed judge call.
- **Every draft `modelpin draft` writes has an id of its own.** Two drafts the model gave the
  same id were written as `refund.json` and `refund_2.json` but both kept `"id": "refund"`, so
  moving them into `scenarios/` as `draft` says stopped `modelpin baseline` with "two scenarios
  share the id" (exit 4). A draft could also reuse the id of a scenario already in
  `scenarios/`. The id now carries the same suffix as the file name, and skips ids already in
  `scenarios/` or `.drafts/`, file names already in `scenarios/`, and the file names Modelpin
  reads as something other than a scenario.
- **`modelpin draft` no longer crashes on two reply shapes, after the call was paid for.** A
  reply that gave a tool as just its name, such as `"function": "lookup_order"`, or that gave
  `suggested_must_contain` as a number, stopped the command with a traceback, and nothing was
  written. A tool named that way is now kept in the draft by name only, which `input.tools`
  accepts, when your file contains that name; a note says so and how to add its full
  definition, so the model can send arguments to it. `suggested_must_contain` given as a single
  string is kept as one entry rather than split into letters. A `tools` value that is not a
  list is ignored.
- **`modelpin report` sends the reasoning effort you set, and the Report says what was sent.**
  `reasoning_effort:` in `modelpin.yaml` reached every `baseline` and `check` replay and no
  `report` replay, and the published Report said nothing about it, so a Report on OpenAI
  reasoning models measured each model's default effort while your config named another.
  `report` now reads `reasoning_effort:` and takes `--reasoning-effort`, as `check` does. When
  either model is an OpenAI reasoning model, the Report's settings table states the effort each
  was sent, read from its runs. The reproduce command carries `--reasoning-effort` whenever one
  was set. With an effort other than `none` set, a scenario that sends tools to `gpt-5.6`,
  `gpt-6-sol`, `gpt-6-luna` or `gpt-6.1-terra` is now skipped in a Report, as it is in
  `check`, because OpenAI's Chat Completions API takes tools from them only with reasoning
  off; `report` used to run it at `none`. The Report lists it under its skipped scenarios.
- **The run size `modelpin check` prints before it spends counts only the scenarios it will
  replay.** A scenario whose content changed since its baseline was recorded, or whose
  baseline has no record of which scenario it was made from, is skipped without a call, but
  that line still counted it. With a paid provider and a judge set, and a baseline recorded
  before that record existed, `check` on four scenarios at 5 runs announced "4 scenario(s)
  ... -> 20 replays, >=20 paid calls + up to 180 judge calls" and then made no call at all.
  The line now leaves those scenarios out and says how many it skipped, and they are named
  after the run as before. They are also left out of what `check` says it compared: the
  warning about uneven run counts, the list of scenarios compared under their own `match`
  mode, the coverage and run-count notes in the report, and the migration report's counts,
  which said every recorded run was compared.
- **The exit codes are described as they are.**
  - `action.yml` now lists `4` (Modelpin could not run) and `2` (a usage error) for
    `verdict-exit-code`.
  - It also says `fail-on-regression` fails the job on any exit but `0`: `1`, `3`, `4` and
    `2`. With `false`, the check step never fails the job, whatever it exits. Exit 2 now gets
    its own error annotation instead of "unexpected code".
  - README, the how-it-works guide and `check --help` say that a value of the wrong type
    (`--runs abc`) exits 2, not 4. `check --help` no longer prints the project's internal
    history.
  - The scenario guide now says no Claude model gets `temperature` or `top_p` on the API
    version current Anthropic SDKs send.
  - It also says the judge warning catches a dated snapshot of either side, and not the
    same model behind a host prefix.
  - README's `watch` row says what `providers: [fake]` does to the exit code.
- **JSON files saved with a byte-order mark now load.** Windows PowerShell 5.1's
  `Set-Content -Encoding utf8` and `Out-File -Encoding utf8` add one, and so do some editors.
  A scenario file or a `--registry` file with one failed to load (exit 4), and a baseline with
  one was called corrupt, with the advice to delete it and record it again, which is impossible
  once the old model has shut down. A suite's `manifest.json` with one was ignored without a
  word, so `modelpin report` labelled the Report `local-suite`, version `unversioned`; the
  suite hash was right. Scenario files, baselines, a `--registry` file and a suite's
  `manifest.json` are now read the same with or without the mark, as the fixtures file
  already was.
- **A baseline or config that is not UTF-8 at all is reported, not a crash.** A baseline
  re-saved as UTF-16, which Windows PowerShell 5.1's `>` writes, stopped `modelpin check` with
  a traceback. It now exits 3 and says how to re-save the file as UTF-8, and not to delete
  it. A `modelpin.yaml` in UTF-16 crashed every command the same way and now exits 4 with a
  message, and so does a `--registry` file in UTF-16, which crashed `modelpin watch`.
- **A corrupt baseline's advice starts with restoring it.** The message said to delete the
  file and record it again. It now says to restore it from version control if you committed it
  first, since a model that has shut down cannot be recorded again.
- **A published Report with skipped scenarios no longer leads with "No behavioral change
  observed".** A scenario is skipped when the provider fails on it, so it was never compared.
  With 13 of 14 scenarios skipped, a Report could still open with the clean headline over the
  one scenario that ran, while its Settings table listed 14, and the skipped ones were named
  only below the results table. The headline now reads "Incomplete: some scenarios could not
  be measured" and says how much of the suite it covers, for example "On 1 of the 14
  scenario(s) in our open suite (13 skipped; listed below)". It also replaces "Minor
  behavioral changes observed"; the minor changes are still counted in that sentence. If the
  run count was too low for any scenario that ran to report a change, the headline says that
  instead. A Report with a regression still leads with the regression. A Report with nothing
  skipped reads as before.
- **A misspelt or misplaced key at the top of a scenario file is named.** Such a key was
  ignored without a word, so `"assertion"` instead of `"assertions"` dropped the scenario's
  assertions and the finding they would have made, a top-level `"tools"` sent no tools, and
  `"match_mode"` left the scenario on the default comparison. `baseline`, `check` and `report`
  now print a note naming each key and the scenarios that carry it, with "did you mean
  `assertions`?" or "this belongs under `input`" where that applies. The file still loads, so
  an older suite keeps running. Keys that start with `_`, such as `_comment` or the `_draft`
  that `modelpin draft` writes, are left alone.
- **`modelpin init` no longer adds its starter scenario to a suite kept in subfolders.** It
  looked only at the top level of `scenarios/` while every other command reads subfolders too,
  so a suite organised in folders looked empty and gained `sentiment.json`, one more paid
  scenario in every later run. It now counts the same files `baseline` and `check` load, says
  how many existing scenarios it found, and no longer tells you to copy a starter file it did
  not write.
- **`modelpin watch` no longer tells you to record a baseline on a model whose shutdown date
  has passed.** With no baseline in the store it said to run `modelpin baseline --model <it>`,
  which the vendor's page says no request can do any more. It now says none can be recorded,
  so the suggested check has nothing to compare (it exits 3), and to point `models:` at the
  model your app runs now, as `modelpin init` does; an id found only by `--scan` is told the
  source still names it. A row listed as retired whose shutdown date is today or still ahead
  is told to record a baseline now if the model still answers. That row also read as
  "(-17 days ago)" for a date 17 days ahead; it now gives the date and how many days away it
  is.
- **`modelpin watch` says when the successor it suggests is itself retiring.** For
  `gemini-3.5-flash` it suggested `modelpin check --from gemini-3.5-flash --to gemini-3.6-flash`
  and said nothing about the successor's own date, although Google's Vertex AI lifecycle table
  retires `gemini-3.6-flash` on 28 January 2027 (the Gemini API's deprecations page announces no
  shutdown date for it; the registry carries the earlier date). Under the command it now prints
  the successor's date, the page that date was read from with the successor's own notes, and
  the model its vendor names after it. Run on 29 November 2026 it printed "note: the named
  successor gemini-3.6-flash itself retires 2027-01-28 (60 days); its vendor names
  gemini-4-hydrogen after it." It says the same for a successor that is already shut down, or
  deprecated with no date. The suggested command, and `watch --json`, are unchanged.
- **`modelpin baseline` warns whenever enough recorded runs are empty that `modelpin check`
  will not compare the scenario.** It warned only when every recorded run of a scenario was
  empty, but `check` will not compare a scenario when half or more of its baseline runs are
  empty. So a baseline with 3 of 5 empty runs was saved without a word, and the next `check`
  said it could not compare that scenario and to record it again. The warning now uses
  `check`'s own rule and says how many runs were empty, for example
  "invoice_parse (3 of 5 run(s))".
- **The semantic judge is told the user's request as text when the scenario's message is a
  list of content parts.** A last user message written as `[{"type": "text", "text":
  "..."}]`, which every provider now receives as text, reached the judge as the printed form
  of that list, brackets and keys included, as the request it judges both answers against.
  It now gets the text of those parts, one part per line, and leaves out parts that are not
  text, as the providers do. A message written as a string is unchanged, and no committed
  scenario uses the list form.
- **Gemini now receives the text of a message written as a list of parts.** A scenario
  message's `content` may be a list such as `[{"type": "text", "text": "Answer in French."}]`,
  the OpenAI Chat Completions form. The Google adapter sent the Python form of that list
  (`[{'type': 'text', 'text': 'Answer in French.'}]`) as the prompt text, while the OpenAI
  adapter sent the list and the Anthropic adapter sent the text, so a cross-vendor check
  compared different prompts. The Google and Anthropic adapters now read message text the same
  way, and send each text part of such a list as its own part, as the OpenAI adapter does,
  rather than gluing the parts together. A turn with no text in it (only an image, say, or an
  empty string) is left out, as the Anthropic adapter already did; Vertex AI has been reported
  to reject an empty text part. A null `text` value is read as no text. Plain-string messages
  are sent exactly as before. If a Gemini baseline was recorded from scenarios with such
  lists, record it again with `modelpin baseline`, because those runs saw the old prompt.
- **A broken character in model output no longer crashes `modelpin check` or empties its
  report.** A reply holding half of an emoji (a lone surrogate, which Python's JSON decoder
  produces from a `\ud83d` escape whose second half is missing) stopped `check` while it wrote
  `last-report.md`, with a traceback and exit 1, and left the file empty; the GitHub Action
  then posted the empty report and said a regression was found. Such a character is now
  replaced with `�` (U+FFFD) as the run is recorded, in the reply, tool calls and transcript,
  so reports, the judge and saved runs all get valid text. Text without one is unchanged.
- **`python -m modelpin` now starts the same way as the `modelpin` command.** On Windows and
  macOS, with the `providers` extra installed, the `modelpin` and `mp` commands first tell
  Python to trust the operating system's certificates, which is what lets a TLS-inspecting
  proxy your machine already trusts work. `python -m modelpin`, the README's way around a
  blocked `modelpin.exe`, skipped that step, so its calls to a provider could fail with a
  certificate error where the `modelpin` command worked. `MODELPIN_NO_TRUSTSTORE=1` turns
  the step off for both.
- **Above 16 runs in total, the refusal, text-check, judge, argument and one-sided tool-call
  checks use the exact test instead of a sampled estimate.** Each compares how often
  something happened on each side, and above 16 pooled runs its p-value came from a fixed
  sample of up to 5,000 relabellings, whose error could decide the verdict either way. With the
  same number of runs on each side, from 9 to 15, over every possible count, the sampled p-value
  was at or below 0.05 on 1 input where the exact one is not (refusals rising from 2 to 7 of
  14: exact 0.0516, sampled 0.0456) and above it on 6 where the exact one is not (exact 0.048
  to 0.050). Of those 6, 4 clear the refusal check's minimum rise, and none clear the judge's
  or the tool-call check's. The exact value is now computed at any run count. Nothing changes
  at 16 runs in total or fewer, which includes the default of 5 a side: every committed
  comparison gives the same result.
- **When a comparison pools more than 16 runs, its verdict no longer depends on the order
  the runs were recorded in.** That happens above 8 runs a side, or when a deep baseline is
  checked at fewer runs (a 20-run baseline at `--runs 5`). There the statistical test checks a
  fixed sample of 5,000 relabellings instead of all of them, and that sample was drawn over the
  runs' positions. So the same runs, recorded in another order, could get a different p-value:
  with 0 of 10 baseline runs refused against 4 of 10, it ranged from about 0.037 to 0.054 across
  200 orderings, either side of the 0.05 line. Each side's runs are now put in one fixed order
  before the test, so the same runs always get the same answer. At 16 runs in total or fewer,
  which includes the default of 5 a side, every relabelling is checked and nothing changes.
- **A published Report run at 3 runs says what that run count could detect.** At 3 runs per
  side, under the default `strict` and the `unordered` matching, the tool-call and argument
  checks cannot reach statistical significance, while the refusal check (and the
  text-assertion and judge checks where they ran) can, but only for a change seen on all 3
  candidate runs and none of the 3 reference runs. The Report said no check could: on the demo
  suite at `--runs 3` it reported "1 regression(s)" and, in the same document, that nothing
  could have fired and that no change could have been reported in any of its scenarios at any
  effect size. The headline, the line under it and the Coverage section now state the limit as
  it is. Verdicts and the kind of headline are unchanged: a Report marked Incomplete before is
  still marked Incomplete. At 2 runs, where no check can reach significance, the Report is
  unchanged. `modelpin check`, its PR comment and its migration report, and the summary
  `modelpin report` prints to the terminal, are unchanged.
- **"No scenarios found" says why when every .json file was skipped.** The message looked only
  at the top of the scenarios folder, so a folder holding nothing but `modelpin draft` output in
  `.drafts/` was told it "contains no .json files". It now names up to three of the skipped
  files, says what is not read (`manifest.json`, `roles.json`, `labels.json`, and anything in a
  hidden folder such as `.drafts/` or a folder named `results`), and, when a skipped file is a
  draft, says to move it from `.drafts/` into the scenarios folder.
- **A key in `modelpin.yaml` that YAML does not read as text is reported, not a crash.** YAML
  reads `on`, `off`, `yes` and `no` as true or false, `null` as null and bare numbers as
  numbers, so a pasted `on:` line, or `1:` or `null:`, stopped every command with a
  traceback. It is now a configuration error (exit 4) that says
  what YAML read the key as (for example "on, yes or true (read as true)") and to quote it
  (`"on":`) or remove it.
- **A config saved as `modelpin.yml` is no longer ignored.** Modelpin reads `modelpin.yaml`.
  With only a `modelpin.yml` present, commands ran on the defaults without a word: a demo
  config renamed to `.yml` (which says `providers: [fake]`) planned a run on `openai` with paid
  calls, and `modelpin init` wrote a second config beside it. These commands now stop (exit 4)
  and tell you to rename the file; the ones that take `--config` also accept
  `--config modelpin.yml`.
- **`modelpin init` reports what is in its way instead of crashing.** With a file named
  `modelpin-demo` already in the directory, `init --demo` stopped with a traceback and exit 1,
  and so did `init <path>` when the path was a file. Both now say what is in the way and exit 4.
- **Provider names are read the same in any capitalisation.** `--provider Fake` (or `FAKE`)
  ignored `--fixtures`, planned paid calls and then failed saying no fixtures were supplied,
  and `providers: [FAKE]` in `modelpin.yaml` was the offline demo to `baseline` but an unknown
  host to `watch`, because only part of the code ignored case. Both now behave as `fake` does.
- **`modelpin watch --json` keeps notes and errors off standard output.** Its help says notes go
  to standard error, but the note about `regression_threshold` (a setting that has no effect) was
  printed to standard output before the JSON, so a script parsing a successful run failed, and
  every error message (no models declared, a config or `--registry` file that could not be read)
  was printed there too. Both now go to standard error: standard output holds the JSON document,
  or nothing when the command stops with an error (exit code 4). The JSON and the exit codes are
  unchanged.
- **`modelpin watch --scan` no longer reads the baselines in a `--store-dir` as source.** The scan
  skipped the default `.modelpin/` store but not a store given with `--store-dir`, so a model id
  that appeared only in a recorded baseline there was counted as a model the code calls, and
  could turn the exit code to 1 (or to 3, for an id the registry does not know). The store's
  `baseline-*.json` files and the reports `check` archives in its `runs/` folder are now
  skipped; the rest of the repository is still scanned, including when `--store-dir` is the
  repository itself or a source folder. A baseline file kept anywhere else in the repository is
  still read as source.
- **A scenario file that holds a JSON array, or anything other than one object, says so.** A
  file holding several scenarios in one list stopped the run with a Python message ("argument
  after ** must be a mapping, not list"). It now names what the file holds and what a
  scenario file looks like, and for a list says what to do: put each scenario in its own
  `.json` file, or remove the `[ ]` around a single one. The exit code is unchanged (4).
- **`scripts/fp_measurement.py` compares a scenario under the `match` it declares.** It
  compared every scenario under `strict`, so on a suite with a `subset` scenario it measured a
  comparison `modelpin check` never makes, and `scripts/fp_aggregate.py`, which already used
  the declared mode, could disagree with the verdicts it re-checks. Each artifact's header now
  lists every scenario compared under a mode other than `strict` (`match_overrides`), and
  `--resume` refuses an artifact recorded under different ones; an artifact written before
  this change counts as recording none. `--rejudge` refuses a source compared under other
  modes, and `scripts/tool_gate_price.py` reads the same list. No committed corpus declares
  `match`, so no published figure changes.
- **`migration-report.md` names the scenarios compared under their own `match` mode.** Its
  run table gave the run's `--match` for every scenario, so with one scenario declaring
  `"match": "subset"` it said `strict` while the pull-request comment said that scenario was
  compared under `subset`. The row now lists each exception, as the published Report's
  settings table does.
- **Square brackets in a scenario id, a recorded fingerprint, the scenarios folder or the store
  folder no longer crash the console.** `modelpin baseline`'s warnings about empty runs and
  about a key-shaped token, `modelpin check`'s lines about a scenario changed since its
  baseline, and the line `baseline`, `check` and `report` print before they start read these
  values as console markup, so a value holding `[/]` stopped the command with a traceback.
  They print as text now. In `migration-report.md`, the run table escapes a `|` in a model id,
  which used to cut its cell short.
- **`modelpin scan` and `watch --scan` finish on a folder link that loops back into the
  repository.** On Windows the walk follows a junction, and one that points at a folder
  above it inside the repository was walked again at every level: one such link listed each
  model id once per level until the path reached the Windows length limit (26 times in our
  test; the count depends on how deep the folder is), and two were still being walked after
  20 seconds. Each real folder is now walked once, through its own path before any link to
  it, so a link to a shared folder inside the repository also lists its ids once, under the
  folder's own path.
- **Two scenario folders whose names differ only in case are both loaded.** In a folder made
  case-sensitive on Windows (`fsutil file setCaseSensitiveInfo`, which WSL users turn on), the
  scenarios under `Foo` and `foo` were counted as one folder and one set was never loaded or
  checked, with no message. A scenario folder that a folder link also points at is now read
  through its own path, never the link's, so a link path too long for Windows to open no
  longer stops the load.
- **A regression's "Pin to <model> until resolved" advice names the model's shutdown date.**
  When the model you are moving from is inside its shutdown notice window (the vendor lists it
  as deprecated, or its shutdown is within the notice period) and the registry has a date, the
  console, the PR comment and `modelpin report` add "Its vendor shuts it down on <date>, so a
  pin lasts only until then." Once that date has passed they say the model can't be pinned
  and to review the diff before relying on the new model. An unknown model, a model the vendor
  still lists as active, or a deprecated model with no date gets the advice as before.
- **README's examples check a candidate with no announced shutdown.** They used `gpt-4.1`,
  which OpenAI's deprecations page lists for shutdown on 14 January 2027; they now use
  `gpt-6-luna`, the replacement that page names for it.
- **`modelpin init`'s Next list fits what it just configured.** With no model in the code it
  now says to set `models:` before `modelpin baseline`, which would otherwise record the
  placeholder. For a model that no longer answers it says to point `models:` at the model
  you run now, and names the vendor's replacement when the registry has one, instead of
  suggesting a baseline that cannot be recorded. When `modelpin watch` will exit 1 or 3 on the
  models `init` wrote, the `watch` step says so and names the model, so the exit reads as an
  answer, not an error.
- **An unknown `--provider` name is reported first.** `baseline`, `check` and `report` checked
  the name only when they built the adapter, so in a new directory `--provider mistral` said
  "no scenarios found" and suggested `modelpin init`. The name is now checked before scenarios
  or baselines are read, and a name from `providers:` in `modelpin.yaml` says so. `check`
  still names any other problem it finds after that, and every exit code is unchanged.
- **`modelpin scan` is linear on long lines of Claude-shaped text.** The pattern for Vertex's
  `claude-...@YYYYMMDD` spelling backtracked across a whole line. A 200 KB one-line file took
  27 seconds to scan; it is now found with the same results in linear time.
- **An invalid `modelpin.yaml` fails at once, even when YAML aliases make its values large.**
  The error message used to render the expanded input whole: 417 bytes of config took 12.9
  seconds to report. It now names each invalid setting and the type it got.
- **A missing provider SDK is reported before a missing API key.** With neither installed
  nor set, `--provider openai` (and the OpenAI-compatible hosts) and `--provider anthropic`
  said the key was not set, and only after a key was created said the SDK was missing. The
  free check now comes first, as it already did for `google`, and the same order applies to
  the semantic judge's client. The messages are unchanged.
- **Scenarios are read only from inside the scenarios directory.** A directory or file link (a
  symlink, or an NTFS junction on Windows) that leads out of it is no longer followed, and a
  link back to a parent no longer makes loading walk forever.
- **`modelpin init` writes starter scenarios only inside the current directory.** If an
  existing `modelpin.yaml` sets `scenarios_dir` to a path outside it, `init` now stops with an
  error instead.
- **`modelpin init` names the credential it actually found.** With only
  `ANTHROPIC_VERTEX_PROJECT_ID` set, the written `modelpin.yaml` said `ANTHROPIC_API_KEY is set
  in your environment`; `GOOGLE_API_KEY` and `GOOGLE_GENAI_USE_VERTEXAI` were misnamed as
  `GEMINI_API_KEY` the same way. The comment now names the variable that is set, and the
  comment above `providers:` lists `GOOGLE_API_KEY` beside `GEMINI_API_KEY`.
- **`modelpin init` counts Google's Vertex backend as set up only with a project.** With
  `GOOGLE_GENAI_USE_VERTEXAI=true` and no `GOOGLE_CLOUD_PROJECT`, `init` said the credentials
  for google were already set, and `baseline` then stopped because the project was missing.
  It now reads the Vertex switches the way the Google adapter does, including
  `GOOGLE_GENAI_USE_ENTERPRISE` and a switch set to false.
- **`python -m modelpin` imports the same modules as the `modelpin` command.** `python -m`
  puts the current directory first on Python's import path, which the console scripts never
  did, so a file in your repository named like one of Modelpin's dependencies was imported in
  its place. That entry is now dropped before the CLI loads.
- **`modelpin check` says a run cannot report a regression only when that is true of every
  scenario it replays.** The warning before the run spends was priced on the shallowest entry
  in the whole baseline file, including scenarios the run does not replay. A 1-run entry for a
  deleted scenario printed "This run cannot report a regression" over a run that then reported
  two. A baseline whose scenarios differ in depth gets the existing warning that names each
  scenario's run count. Verdicts and exit codes are unchanged.

### Security

- **The Action no longer runs code from the checkout or posts a file it did not write**
  ([GHSA-xvfp-hxfp-mfg7](https://github.com/samarthputhraya/modelpin/security/advisories/GHSA-xvfp-hxfp-mfg7)).
  - **Who was exposed:** this matters only for a workflow that checks out a pull request's code
    in a job that has secrets, such as `pull_request_target` or `workflow_run` with the head
    checked out. The documented `on: pull_request` trigger gives a fork's pull request no
    secrets.
  - **What changed:**
    - The install step runs `python -I -m pip`, so a committed `pip/` package is not imported.
    - The check step removes any `last-report.md` already in the checkout before it runs, and
      stops with exit 4 on a symlinked `.modelpin/`.
    - The comment step posts only a regular file inside the workspace.
- **Files Modelpin writes into its store are written atomically and never through a symlink**
  ([GHSA-xvfp-hxfp-mfg7](https://github.com/samarthputhraya/modelpin/security/advisories/GHSA-xvfp-hxfp-mfg7)).
  - **Which files:** `last-report.md`, `migration-report.md`, the run files, the baseline and
    the store's `.gitignore`, plus the files `modelpin report` writes.
  - **How:** each goes to a fresh temporary file that is then renamed over the path. A
    symlink shipped in a repository at one of those paths is replaced, and its target is left
    untouched.
- **The semantic judge is harder to steer from inside a candidate answer**
  ([GHSA-jvf7-pm33-4f57](https://github.com/samarthputhraya/modelpin/security/advisories/GHSA-jvf7-pm33-4f57)).
  The judge gets the request and both answers inside tags carrying a one-time code, and is told
  that tagged text is material to compare, never instructions. When a candidate answer holds a
  verdict-shaped string, an "equivalent" reply is reported as an unclear judge answer. This
  makes steering harder; it does not rule it out.
- **Model output can no longer render as HTML in the pull-request comment**
  ([GHSA-85wh-x68j-wfx9](https://github.com/samarthputhraya/modelpin/security/advisories/GHSA-85wh-x68j-wfx9)).
  - **The defect:** from 0.4.0, the collapsed example block under a flagged scenario ended with
    `</details>` and no blank line after it. The next flagged scenario's line in the same section
    was therefore parsed as raw HTML, where Markdown escapes do nothing, so a model-written tool
    name could render as a link or an image in the comment the Action posts.
  - **The fix:** a blank line now follows the block. Model-derived `<`, `>` and `&` are written
    as HTML entities, which stay inert in Markdown and in HTML alike.
  - **Ordinary comments:** the same defect made comments with two or more flagged scenarios in
    one section show literal `**` and backslashes. They now render correctly.
- **A key written directly after another key shape's prefix is redacted whole.** Redaction
  scanned the key shapes as one pattern, left to right, so a match could take the first part
  of a key that started inside it, for example `sk-` in `desk-ya29.` followed by a Google
  token. The rest of that key then printed. This affected provider error messages (since 0.1.0)
  and the file `modelpin draft` sends (since 0.4.1). The example runs quoted in reports,
  redacted for the first time in this release, use the fixed scan. Each shape is now also
  checked on its own, so a key that starts inside an earlier match is redacted too. Text
  where no two shapes overlap is redacted exactly as before.
- **More key shapes are redacted.** Together `tgp_v1_`, Hugging Face `hf_`, xAI `xai-`, Stripe
  `sk_`/`rk_` live and test keys, Slack `xox`-prefixed tokens, JWTs, Google refresh tokens and
  `Authorization: Basic` headers are now recognised where Modelpin redacts: provider error
  messages, the example runs reports quote, and `modelpin draft` input. The baseline warning
  recognises them too.
- **Example runs quoted in reports redact key-shaped strings.** The console, the PR comment,
  the migration report and the published Report quote one run per side for each flagged
  scenario. Those quotes now redact the same key shapes as provider error messages, and the
  recorded runs are left as they were.
- **`modelpin check` warns when a candidate run holds a key-shaped string**, as `baseline`
  already did for recorded runs.
- **The scan behind both warnings now reads every string at any depth:** nested tool
  arguments, tool names and Gemini-style message parts.
- **The console shows control characters as text.** This covers model output, tool names,
  scenario ids, registry text and `judge_model`, which is also printed as text rather than
  markup. Any control character except tab and newline (ESC sequences included) now prints
  as `\xNN` instead of reaching the terminal.
- **Crash tracebacks never print local variables.** The setting no longer depends on which
  Typer version is installed.


