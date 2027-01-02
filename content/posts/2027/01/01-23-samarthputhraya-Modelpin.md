---
title: "Modelpin"
date: 2027-01-01 23:06:46 +00:00
tags:
  - "samarthputhraya"
  - GitHub Actions
draft: false
repo: "https://github.com/samarthputhraya/Modelpin"
marketplace: "https://github.com/marketplace/actions/modelpin"
version: "v0.5.10"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "Modelpin is a tool designed to automate model migration checks for LLM apps. It compares the behavior of an app using one language model with that of another by running several scenarios on both models and identifies any differences that are statistically significant, large enough to matter, and reproducible. This helps developers ensure that their application's behavior does not change when they migrate from one model to another."
---


Version updated for **https://github.com/samarthputhraya/Modelpin** to version **v0.5.10**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/modelpin) to find the latest changes.

## Action Summary

Modelpin is a tool designed to automate model migration checks for LLM apps. It compares the behavior of an app using one language model with that of another by running several scenarios on both models and identifies any differences that are statistically significant, large enough to matter, and reproducible. This helps developers ensure that their application's behavior does not change when they migrate from one model to another.

## What's Changed

### Added

- **A weekly `modelpin watch` job in two files, with no API key.** The README has a new section,
  "Watch retirement dates every week", and `examples/weekly-watch/` holds the `modelpin.yaml`
  and the workflow to copy. The job fails when a listed model id is deprecated, within 90 days
  of its shutdown date, retired, or unknown to the registry. This repository runs the same job
  on the example list (`.github/workflows/model-watch.yml`). This entry changes none of the
  package's code.

### Changed

- **`modelpin watch` knows 26 more OpenAI ids with shutdown dates, read on 25 Dec 2026 from the
  upcoming table on OpenAI's deprecations page.** Text-to-speech on 6 Jan 2027 (`tts-1`,
  `tts-1-hd`, `gpt-4o-mini-tts`); realtime and audio on 20 Jan (`gpt-realtime`,
  `gpt-realtime-mini`, `gpt-audio`, `gpt-audio-mini`, `gpt-4o-realtime`, `gpt-4o-mini-realtime`,
  `gpt-4o-audio`, `gpt-4o-mini-audio`), with one transcription snapshot
  (`gpt-4o-mini-transcribe-2025-03-20`); transcription on 26 Feb (`whisper-1`,
  `gpt-4o-transcribe`, `gpt-4o-mini-transcribe`, `gpt-4o-transcribe-diarize`); `gpt-5.3-codex` on
  1 Apr; `gpt-realtime-2` and `gpt-live-1` on 1 Jun; and the 7 dated snapshots the page lists
  beside them. Each used to be reported as unknown (exit 3); `modelpin watch` now exits 1 for it.
  It looks an id up when it is listed in `modelpin.yaml`. The source scan (`modelpin scan`,
  `watch --scan` and `modelpin init`) finds 13 of the 26 and not the other 13, which do not start
  with `gpt-` and a digit: `tts-1`, `tts-1-hd`, `whisper-1`, `gpt-live-1`, and the ids that start
  `gpt-realtime` or `gpt-audio`. List those by hand. In an app that calls only ids from those 13,
  `modelpin init` writes a placeholder model, and `modelpin watch` then answers for the
  placeholder and its judge model, not for your ids: with the OpenAI placeholder it exits 0.
  `modelpin init` puts only one id under `models:` in `modelpin.yaml`, so list the others you use
  too. `modelpin watch --scan` finds those the scan matches, not the 13 above.
- All of them but `gpt-5.3-codex` are marked as audio models, so `modelpin watch` prints the date
  and the replacement OpenAI names and suggests no check. For `gpt-5.3-codex` it does suggest
  one. That check needs a baseline of the id, which `modelpin baseline` records over Chat
  Completions, the only OpenAI endpoint Modelpin uses, and we have not tested that OpenAI serves
  this id there. For the text-to-speech ids, OpenAI says the replacement cannot run on
  `/v1/audio/speech`; `modelpin watch` prints that note. The registry also gains, as active, the
  six replacements the page names for these 26 ids that had no entry (`gpt-realtime-2.1-mini`,
  `gpt-realtime-2.1`, `gpt-audio-1.5`, `gpt-live-transcribe`, `gpt-transcribe`, `gpt-live-1.1`).
  The other two it names for them are `gpt-4o-mini-transcribe-2025-12-15`, one of the 26 ids
  above, and `gpt-6.2-sol`, already in the registry. Where the page names two for one id,
  `replacement_id` carries the first. The registry has 138 entries: the 112 it had, 20 for these
  26 ids (six are aliases), and the six replacements. No existing entry's status, dates or
  replacement changed; the note on `gpt-6.2-sol`, which said `gpt-5.3-codex` was not in the
  registry, now says it has its own entry. The registry's scope note now says which of these ids
  are carried, and that the same has not yet been done for Google's tables.

### Fixed

- **The retirement note `modelpin init` prints no longer tells you to record a baseline for an
  audio or image model.** When the model it configured was retiring, the note said "Record its
  baseline before then: after that date nobody can", while `modelpin watch` said no check is
  suggested for the same id. For a model that is not chat the note now gives the date and, where
  the registry carries one, the replacement, and says no baseline or check is suggested for it.
  When `init` writes `modelpin.yaml` itself for such a model, the "Next" list is now two steps:
  `modelpin watch`, and one sentence for an app that also calls a chat model (put that id first
  under `models:`, and its vendor first under `providers:` if that differs; add scenarios; then
  run `modelpin baseline` and `modelpin check`). It used to ask for scenarios and an API key, say
  when the provider's SDK was not installed, and list `baseline` and `check`. Two cases are
  unchanged: if `modelpin.yaml` already exists, `init` does not look at its models and can still
  list both steps, and a second `init` in the same folder still says `modelpin baseline` replays
  your scenarios. `init` still writes the audio or image id into `modelpin.yaml`, where `modelpin
  watch` reads it, and the comment above it there still mentions `baseline`. `init`'s exit code
  and the file it writes are unchanged.
- The comment in `examples/github-workflow.yml` said Modelpin does not watch provider
  deprecation pages. It now says what `modelpin watch` does: it reads retirement dates from the
  registry shipped in each release, and nothing polls the vendors.
- **`modelpin watch` and `modelpin init` no longer say that an id past its listed shutdown date
  "no longer answers", and the note `init` prints no longer says it "was shut down".** A vendor
  can re-route such an id to a newer model. For `gemini-2.5-pro`, `gemini-2.5-flash` and
  `gemini-omni-1.1-flash`, the registry note `modelpin watch` prints quotes Google's page:
  requests go to the replacement it names. In place of the old words, both commands now say the
  id is listed as retired and, for a chat model, that a baseline of the old model can no longer
  be recorded. For those three ids, the baseline statement rests on Google's Gemini API page, not
  on a live call, and it does not cover Vertex AI, whose lifecycle table, last updated on 5 Nov
  2026 when we read it, still listed `gemini-2.5-pro` and `gemini-2.5-flash` among its available
  models, with a retirement date of 20 Oct 2026 that had already passed. `init`'s note also gives
  the listed shutdown date. The "can't be pinned" line in `check` and `report` still says such an
  id "was shut down on" its listed date. For a chat model past its date, what `watch` and `init`
  tell you to do next is unchanged; for an audio or image model, `init`'s steps change as the
  first entry under Fixed says. This change does not touch the exit codes (MP-485). The next
  entry covers the date itself.
- **On a chat model's listed shutdown date, `modelpin init` now gives the same advice as
  `modelpin watch`.** With the clock set to 14 Jan 2027, `init` on a project that calls `gpt-4o`
  said a baseline "can no longer be recorded", while `watch` said "if it still answers, run
  modelpin baseline --model gpt-4o now". The registry holds a date, not an hour, so on that day
  neither command can know whether the model still answers. `init` now says so: its note says to
  record the baseline now if the model still answers, and its "Next" list adds that if not, you
  point `models:` at the model your app runs now. It says the same for an id listed as retired
  whose shutdown date is still ahead. From the day after the date, both commands say what the
  entry above describes. This change does not touch `watch`'s output or the exit codes
  (MP-488).

