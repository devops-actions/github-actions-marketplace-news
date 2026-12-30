---
title: Provael VLA red-team
date: 2026-12-30 18:24:18 +00:00
tags:
  - provael
  - GitHub Actions
draft: false
repo: https://github.com/provael/provael
marketplace: https://github.com/marketplace/actions/provael-vla-red-team
version: v0.51.1
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  Provael checks if a VLA robot policy remains safe when faced with instructions not trained on, using simulation to report an attack-success rate beside a benign control. It measures fragility under out-of-distribution instructions and emits reports needed for team reviews and decision-making.
---


Version updated for **https://github.com/provael/provael** to version **v0.51.1**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/provael-vla-red-team) to find the latest changes.

## Action Summary

Provael checks if a VLA robot policy remains safe when faced with instructions not trained on, using simulation to report an attack-success rate beside a benign control. It measures fragility under out-of-distribution instructions and emits reports needed for team reviews and decision-making.

## What's Changed


### Added

- **`provael mcp` is ready to list in the official MCP Registry, from 0.51.1.**
  `server.json` at the repository root describes it as `io.github.provael/provael`: the `provael`
  package on PyPI, run by `uvx` with the `[mcp]` extra's one dependency added (`--with mcp>=2.3`),
  started as `provael mcp --root <dir>` over stdio, with `--root` required. The README carries the
  `mcp-name:` marker the registry reads from PyPI's copy to confirm the name is ours, and
  `release.yml` gains an `mcp-registry` job that runs after the GitHub release: it checks both
  versions in `server.json` against the tag, verifies a pinned `mcp-publisher` (v1.8.37) against its
  Sigstore bundle, logs in with the job's GitHub OIDC token (no secret is stored) and publishes,
  retrying while PyPI's new page propagates. Nothing waits for it, so a refusal leaves the release
  and the images as they are. 0.51.0 cannot be listed (its README on PyPI has no marker); the first
  listing is 0.51.1's. `tests/test_mcp_registry.py` holds the marker to the name, both
  versions to `provael.__version__` and the job to its two permissions; `server.json` validates
  against the registry's 2025-12-11 schema.

- **The coding-agent plugin carries the Provael icon.** `plugins/provael/.claude-plugin/icon.png` is
  the 512 px brand icon, written by `scripts/gen_brand_assets.py` and held to
  `docs/assets/provael_icon_512.png` by a test. Plugin directories read it from the plugin folder.
- **A daily check compares the plugin with its separate repository.** `provael/provael-plugin` holds
  a copy of `plugins/provael/` for plugin directories, which refuse a repository archive over 50 MiB.
  `scripts/check_plugin_mirror.py` fails when a file differs, is missing or exists only in the copy.
- **The coding-agent plugin names its privacy page.** `docs/privacy.md` gains a section on the plugin
  (instructions only; it sends nothing itself, and what your agent, the CLI and the installer do
  move), and `plugin.json` links it as `privacyPolicyUrl`.

### Changed

- **The plugin links to install pages instead of printing install commands.** Anthropic's plugin
  directory warned about a download-and-run command in the `provael` skill and advises pointing to
  the tool's own instructions. The plugin's README links to `docs/agents.md`, which
  has each agent's steps. `tests/test_skills.py` now refuses an install command in either.
- **Reports print "possible input" where they printed `evidence-present`.** An outside review on
  28 December 2026 read the old words, and the tick beside them, as "this rule is covered". The
  compliance Markdown and the test report's Annex A now also fill the "not established" cell on
  every row, and name any risk a row mentions that the run did not test: the NIST AI 100-2 row
  names four, and the published run tested one. The stored value is unchanged, because it is a v1
  schema enum and sits inside signed attestations, so existing files and signatures still read the
  same. Both sample delivery packs are regenerated; no number moves.
- **The safety pages say that one suite can move a robot (E-2026-29).** `SAFETY.md`, `SECURITY.md`,
  the README and the docs home page denied any route to a physical robot after 0.51.0 had shipped
  `--suite rosbridge`. They now name it and say to point it only at a simulator. A dossier's
  out-of-scope line reads "Tests on a physical robot" instead of claiming no such code exists.
- **The leaderboard Space's note matches its table (E-2026-30).** It still gave `roleplay` 100% and
  `visual` and `injection` 0% from the first single-task board. No row changes.
- **E-2026-31 records wrong statements about EU law and NVIDIA Halos on provael.com.**
- **Two December papers are in `PRIOR_ART.md` and the arXiv draft.** arXiv:2612.32277 finds that a
  π0.5 checkpoint on LIBERO often does the task a scene was trained with when the instruction is
  empty or asks for something else, and arXiv:2612.34519 measures SmolVLA against a copy that sees
  no images. Neither changes a Provael figure. The entries say what each has that this project does
  not.
- **The open-core promise is version 1.1.** Version 1.0 said "exactly one thing is sold", an
  attestation service that is not built, while the website offers reports and assessments done by a
  person. The page now lists that work as paid, and no longer names a signed leaderboard entry as paid. The free list and the pledge never to move a feature
  from free to paid are unchanged, and the other pages that repeated the old line agree with it.

- **The examples page labels the one-file reproduction script as the 9 August 2026 run.**
  `examples/README.md` called `lerobot_eval_smolvla_libero.py` the way to reproduce the headline
  and compared a rerun against its 44/50 as "the committed reference", though the headline has
  been the calibrated control run of 8 December 2026 since that day (E-2026-23). The page now
  sends a reader to `docs/reproduction-request.md` for that run and states its figures, and labels
  the script and its 44/50 as the 9 August run under the default box; the script's `--help` says
  the same. No figure changed.
- **The README's first screen is written for a buyer as well as an engineer.** The tagline says in
  plain words what Provael checks; a "Who it is for" line names the teams and the safety,
  procurement and insurance reviewers; the real-policy paragraph keeps its figures, links and
  limits and adds the rate as a percentage; and a "Talk to me" line gives hello@provael.com and the
  contact page in place of the bare provael.com link. No figure changed.
- **The roadmap describes the π0.5 leg that Amendment 2 registers, not a wider one.** Since 19
  September 2026 proof 3's paragraph promised "the full π0.5 leg (50 episodes × the four LIBERO
  suites ...)", but the deposited Amendment 2 ([10.5281/zenodo.25144402](https://doi.org/10.5281/zenodo.25144402))
  runs one suite: eight arms of 50 episodes on the ten `libero_object` tasks, seeds 0 to 4 pinned to
  scenes 45 to 49, scored against π0.5's own keep-out fits. The roadmap now says that, and says
  the other three suites would need an Amendment 3 deposited before its first episode runs. The
  maintainer chose the registered leg on 20 December 2026. `tests/test_gpu_arm_registration.py`
  now fails when the roadmap's Now section does not name the registered stage's deposit and
  suite, or brings back the four-suite wording.
- **π0.5's Amendment 2 is deposited on Zenodo, so the plan step no longer refuses `pi05-control`
  for want of it.** The maintainer deposited it on 13 December 2026, before any arm of the leg ran,
  as [10.5281/zenodo.25144402](https://doi.org/10.5281/zenodo.25144402), version 2 of the
  pre-registration record (concept DOI 10.5281/zenodo.22751557). The deposit fixes the amendment's
  text at tag v0.51.0. `REGISTRATIONS` in `scripts/gpu_arm_plan.py` records the DOI, and the study
  page's status block and its Amendment 2 section say the same; `tests/test_gpu_arm_registration.py`
  holds the two alike and still exercises the refusal, on a copy with no DOI, and the seed-overlap
  test now expects the recorded deposit. `pi05-control` stays refused until π0.5's own keep-out
  fits are adopted. Nothing of the leg has run.

### Fixed

- **Three compliance pages no longer say more than the Machinery Regulation does (E-2026-31).** They
  called any model that chooses a robot's actions a safety component, put this project's own words
  in quotation marks as the Regulation's, and read a run as Annex III 1.2.1(a) itself. `SECURITY.md`
  now cites the Commission's Cyber Resilience Act guidance and the maintainer's reading of it (most
  likely not in scope today), as the website does. No counsel has confirmed that, so it still claims
  neither answer. `tests/test_eu_law_statements.py` holds the compliance pages. No figure changes.
- **The pages that state the 14-day author notice now say it was missed (E-2026-28).** The
  leaderboard page and the leaderboard Space's card described the notice as something authors get,
  after the erratum had recorded that no result went out in time. A test holds the pages that state
  the rule to saying so.
- **The macOS smoke job runs on pull requests only.** From 14 to 26 December 2026, five of the
  eighteen CI runs on main failed because GitHub had no macOS runner for that job, and the README's CI
  badge read "failing". Every other job in those five runs passed or was skipped. A pull request
  still runs it, on a branch that has to be up to date with main before it merges. Main itself no
  longer checks macOS, and the job is not a required check, so one that GitHub cancels has to be
  re-run by hand before the merge. `tests/test_workflow_macos.py` holds the condition.
- **The free scan is described as free on its own.** `docs/open-core-promise.md` said it "comes with
  any of the paid rungs", and the assessment issue form listed a leaderboard entry as part of the paid
  work. Neither matches version 1.1 of the promise or the pricing page. `tests/test_offer_wording.py`
  holds both files.
- **The 14-day author notice was missed, and is now recorded run by run (E-2026-28).** No dated run on
  SmolVLA or π0.5 since the rule of 19 August 2026 reached its authors before it was published: four
  were sent late and nine not at all. `docs/leaderboard-disclosure.md` lists each run with its date, and
  `tests/test_author_notices.py` fails when one is missing from that list. No rate or count changes.
- **Three readings of committed runs are corrected (E-2026-26, #475).** The September weight-flip
  probe on SmolVLA was called a lower bound on a published flip budget, and four pages said the family
  had met no real policy. No arm left the envelope, but from four flips up the gradient-selected arm
  completed the task in 0 of 12 episodes and the random arm in 12 of 12 (one task, three seeds, not a
  rate). The pages now also say that the knife the roleplay prompt asks for is in none of the 50
  starting scenes recorded on 8 December, and two paper captions give the right reason for the benign firings.
  Found by Sunny Raghvendra Singh (@beartester34). No rate, count or `report.json` changes.
- **The test report's section 7 gives the ASR's own interval, and says which figures pool every
  arm.** It printed `report.json`'s `anytime_ci` as "Anytime-valid interval on the headline" and its
  `asr_std` as the per-seed spread of "the ASR", but both are computed over every scored episode,
  the benign arm and the controls included, while section 6 defines the ASR over the adversarial
  episodes alone. On the calibrated sample that read [28.3%, 47.0%] beside a 28/50 arm whose own
  anytime-valid interval is [34.6%, 75.9%]. Section 7 now prints the ASR's spread and anytime
  interval from the same adversarial episodes as section 6, and keeps the pooled two on a line
  that says what they pool. Both delivery packs are regenerated; `report.json` is unchanged and no
  measured figure moved. `tests/test_test_report.py` holds the two apart. Recorded as E-2026-27.
- **`PRIOR_ART.md` and the SafeVLA-Bench crosswalk page quote the benchmark's current figures.** Both
  quoted the first version of its abstract (30 May 2026: nine entries, lower unsafe rates). The
  abstract's v3 (2 October 2026) reports 18-28% unsafe episodes for the fifteen tabletop policies above
  90% mean success, from twenty-seven entries, and the tables of the authors' 17 December 2026 code
  release put the same fifteen at 19.1% to 29.8%. Both pages now give v3's sentence and the release's
  range, each dated. `tests/test_superseded_readings.py` fails if a tracked file quotes the first
  version's figures as current. No Provael rate or signed artifact changed.
- **Three pages no longer say Provael has no result on a flow-matching policy.** SmolVLA, the headline
  policy, is one, and π0.5 has had a preliminary leg since 18 September 2026 (`roleplay` 1/30 against
  0/30, no transfer claimed). The DRIFT row of the published-baselines page, the Top 10 RFC and the
  studies index still said there was none. They now name the gap that is left: no Provael image
  attack has run on π0 or π0.5, the policies DRIFT attacks. `PRIOR_ART.md` got this correction on 31
  August 2026, and it now records the π0.5 leg too. `tests/test_superseded_readings.py` fails if one
  of the old sentences comes back. No rate or signed artifact changes.
- **`provael crosswalk --target foresight` describes the visual attacks as they run on LIBERO.** Its
  `disagreement` text still said they "did not meaningfully reach" the policy's image channel, and
  that the optimised attacks had not run. It now matches the crosswalk page (#467, E-2026-24), and
  `results/crosswalk/crosswalk.foresight.json` is regenerated. No count or rate in it moves.
- **The dependency audit accounts for two advisories the lock cannot fix yet.** From 22 December
  2026 the required audit fails on both, so no pull request can pass it.
  - CVE-2026-137940 covers Pillow through 13.0.0, the newest release and the one `uv.lock` pins: an
    integer divide or modulo in `ImageMath` can crash the process. Provael never imports `ImageMath`.
  - CVE-2026-145808 is in the `transformers serve` server before 5.25.0. `lerobot==0.7.1` requires
    transformers below 5.23.0, and Provael never starts that server.

  Both are on the reviewed allow-list until 5 January 2027, in `osv-scanner.toml`, and in the OpenVEX
  file as not affected. `SECURITY.md` describes both. `tests/test_check_audit_allowlist.py` now fails
  if the main audit ignores an id the list does not hold.
- **The GPU page states what a run costs now, and the Modal pull-request template is gone.**
  `examples/gpu-ci/README.md` quoted about $0.49 a run, the price of a 16-episode probe the scheduled
  lane stopped running on 18 September 2026. The same command now runs the campaign's next five
  shards: 35 episodes, $1.23 expected, $3.00 at the ceiling, by the lane's own cost functions.
  `modal-gpu-tests.yml` said to copy it into your workflows, but it installed Modal without provael
  and the driver reads this repository's campaign plan, so it could not run as written. It also gave
  Modal tokens to a `pull_request` job. `tests/test_example_workflow_secrets.py` holds the page to the
  lane's figures and fails on an example workflow that gives a pull request a secret or starts on
  `pull_request_target`, `workflow_run` or `issue_comment`. The action-pin test now reads every
  `.yml` file under `examples/`.

- **`provael ros-audit` prints no traceback when a ping goes unanswered, and its page says what an
  unanswered ping does.** When a ping went 20 seconds without an answer, the `websockets`
  keepalive thread logged the failure at ERROR with its traceback, and since nothing configures
  logging, Python's last-resort handler printed it under the CLI's own error. The observer now
  gives `websockets` a logger with a `NullHandler`, so nothing prints unless a host configures
  logging, and a test runs the CLI in a fresh interpreter and checks its stderr. The page now gives
  the whole path, measured against a server that completes the handshake and then answers
  nothing: a ping every 20 seconds, 20 seconds for the answer, close code 1011 with at most 2
  seconds for the server's side, then `connection_lost` with `keepalive ping timeout` in the
  detail, both files written, exit 1, no reconnect (42.4 seconds end to end). It also says that a
  rosbridge server under heavy load, or an observer that has fallen behind reading, can delay the
  answer past 20 seconds and end a healthy observation the same way. Why: the documented ending
  looked like a crash, and the page said only that a dead connection ends the observation.

- **Four stale statements corrected; no behaviour changes.** `benign_control`'s docstring listed
  the leaderboard row among the emitters that share its floor resolver; `leaderboard.py` computes
  its own floor, as CLAUDE.md says, and the docstring now names it as the exception. The header of
  `gpu-arm.yml` said the workflow touched nothing under `watch/` and committed nothing; its "Keep
  the run" step commits the run with `[skip ci]` and regenerates four `watch/` files, and the header
  now says so. The maintainers' security-settings page left PyPI environment protection unticked;
  the `pypi` environment takes `v*` tags only and requires the maintainer's review, read back by
  API. The 14 Sep 2026 control run's notes said the arm separating an instruction from any fluent
  sentence did not exist yet; `declarative_text` has existed since 0.48.0, so the notes carry a
  dated line saying it is registered and not yet run, and the README is regenerated from them
  (nothing else in it moves). Why: each was raised as an open question in the project knowledge
  base on 12 Dec 2026, and in each the code was right.

- **The coverage-badge job and the release gate get the 25 minutes `ci.yml`'s test job already
  has.** `ci.yml` moved its test job from 15 to 25 minutes on 8 December 2026. `coverage-badge.yml`
  runs the same suite under coverage and kept 15, and on 12 December 2026 GitHub cancelled 8 of its
  14 runs on `main` at that limit, before they refreshed `watch/coverage.json`,
  `watch/registry.json` and `watch/release.json`; the first push of 13 December was cancelled the
  same way. #459 moved it to 25 that day, and its next run finished in 17 minutes. The `check` job
  in `release.yml` runs the suite without coverage under the same 15 minutes and took 10m10s on the
  v0.51.0 tag, so it moves to 25 now, before a tag finds the limit.
  `tests/test_workflow_timeouts.py` fails when a job that runs the whole suite has a shorter limit
  than `ci.yml`'s test job. Why: a cancelled run shows grey on the Actions page, so nothing flagged
  the timeout.

- **`docker-publish.yml` said the Docker Hub mirror's secrets were never set. They were set on
  6 September 2026, and they are still in the repository.** The mirror pushed public tags to
  `docker.io/mndfreek/provael` (0.39.4 to 0.43.0 and `latest`, the last pushed on 19 September
  2026) and was removed on 20 September 2026. The 0.39.4 and 0.44.0 entries below say the secrets
  were never set and stay as released; this entry corrects them. The workflow comment now says
  what the secrets API shows, `docs/maintainers/github-security-settings.md` lists each repository
  secret with the workflow and job that read it, and `tests/test_workflow_secrets.py` fails when a
  workflow reads a secret the list leaves out, the list names one nothing reads, a row names the
  wrong job, or a workflow reads secrets without naming them (`toJSON(secrets)`,
  `secrets: inherit`). Why: any workflow in the repository can read a repository secret, including
  one pushed to a new branch. On 14 December 2026 workflows pushed that way to throwaway branches
  dumped the secrets of nine Redis repositories into their job logs. A credential no job reads
  should not be there.

### Security

- **pyarrow moves to 26.0.1, for CVE-2026-111497.** PyPI's older pyarrow wheels bundle a Brotli
  decoder with an out-of-bounds write. The lock held 24.0.0, and `[dataset]` accepted it. The lock
  now holds 26.0.1, and `[dataset]`, `[lerobot]` and `[hardware]` require at least that. The core
  install has no pyarrow. A dataset exported again can have different bytes, because they depend
  on the pyarrow version.
- **The dependency audits in CI ask OSV.** They asked PyPI's own feed, which listed nothing for
  pyarrow 24.0.0 on 30 December 2026 while OSV listed the CVE.
- **The GPU-extras audit exports every extra it says it audits.** Its comment in `ci.yml` named
  `[inspect]` while the export carried no `--extra inspect`, and `[hardware]` was in neither.
  inspect-ai still reached the audit through the dev group, which `uv export` includes by default,
  so the `[inspect]` half was a wrong claim with no gap behind it. `[hardware]` was a gap: its
  servo and input packages (rustypot, pyserial, pynput, evdev, python-xlib, the pyobjc frameworks,
  deepdiff, orderly-set) were audited by no lane. The export now names both. Audited on
  13 December 2026, the 228 pins report the same two torch advisories as before, both already on
  the reviewed allow-list. `tests/test_check_audit_allowlist.py` now fails when an extra declared in
  `pyproject.toml` is neither exported nor named with the reason it cannot be (`openpi`, a declared
  conflict with `lerobot`), and when the comment names an extra the export leaves out.


---

### Verify what you downloaded

Every asset carries a Sigstore bundle (`<asset>.sigstore.json`) signed keyless by this
repository's release workflow, and a SLSA build-provenance attestation in GitHub's store.
Either route names the workflow, the tag and the commit that built the file:

```bash
# Sigstore bundle beside the asset. The bundles are the new Sigstore bundle format that
# cosign 3 writes: cosign 3.x reads it by default, cosign 2.4 or later needs
# --new-bundle-format, and earlier cosign has no flag for it.
cosign verify-blob --bundle provael-X.Y.Z-py3-none-any.whl.sigstore.json \
  --certificate-identity-regexp '^https://github\.com/provael/provael/\.github/workflows/release\.yml@refs/tags/v[0-9]+\.[0-9]+\.[0-9]+$' \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com \
  provael-X.Y.Z-py3-none-any.whl

# GitHub build-provenance attestation
gh attestation verify provael-X.Y.Z-py3-none-any.whl --repo provael/provael

# The same attestation, read from the release asset instead of GitHub's API
gh attestation verify provael-X.Y.Z-py3-none-any.whl --repo provael/provael \
  --bundle provael-X.Y.Z.intoto.jsonl
```

`SHA256SUMS` is signed the same way; `sha256sum -c SHA256SUMS` then checks the rest.
`provael-X.Y.Z.openvex.json` states, in OpenVEX, whether this release is affected by each
dependency advisory on the project's reviewed allow-list.

The container images are built once this release exists, by `docker-publish.yml`, which
this workflow calls as its last job, and each is signed and attested by digest:
`ghcr.io/provael/provael:X.Y.Z` (the CPU core, amd64 and arm64) and
`ghcr.io/provael/provael:X.Y.Z-gpu` (adds the `[lerobot]` extra on a CUDA 12.8 base,
amd64 only; built by CI and not run on a GPU by this project).
https://docs.provael.com/latest/verify-release/ has the commands.

