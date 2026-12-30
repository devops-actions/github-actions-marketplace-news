---
title: Gorilla Fieldkit privacy scan
date: 2026-12-30 01:26:46 +00:00
tags:
  - gorillanobakaa-dot
  - GitHub Actions
draft: false
repo: https://github.com/gorillanobakaa-dot/Gorilla.Fieldkit
marketplace: https://github.com/marketplace/actions/gorilla-fieldkit-privacy-scan
version: v0.12.5
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Fieldkit is an AI harness designed to help neurodivergent users with ADHD, autism, dyslexia, or bipolar disorder create AI agents that can run efficiently on their own laptops without the need for a paid cloud service. It provides 413 tested tools and built around how the brain works, offering a free, offline solution where every part of the harness is accessible from the terminal.
---


Version updated for **https://github.com/gorillanobakaa-dot/Gorilla.Fieldkit** to version **v0.12.5**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/gorilla-fieldkit-privacy-scan) to find the latest changes.

## Action Summary

Fieldkit is an AI harness designed to help neurodivergent users with ADHD, autism, dyslexia, or bipolar disorder create AI agents that can run efficiently on their own laptops without the need for a paid cloud service. It provides 413 tested tools and built around how the brain works, offering a free, offline solution where every part of the harness is accessible from the terminal.

## What's Changed

# The first AI harness built for neurodivergent people

For people with ADHD, autism, dyslexia or bipolar disorder, people with no IT background, and people with no money. Free, offline, made for old laptops.

## What this is

Fieldkit is a free harness: the working layer your AI runs on, on your own computer. Your AI, a large one in the cloud or a small one on your laptop, does the work through it, quietly, in the background: tested tools check each result, undo mistakes and ask before anything risky. You say what you need in plain words. You never have to open a terminal. And when you want control, every part also answers to you from the terminal, with no AI and no internet. That is a choice, never a requirement.

It is built for people with ADHD, autism, dyslexia or bipolar disorder, for people who never studied IT, and for old laptops.

## Should you download it?

If you are new: yes. If you have `v0.12.4` and use Fieldkit by yourself: there is no hurry. If you let AI workers do many jobs unattended: yes, please update, because they wait less.

## Why this matters

Waiting costs money when you pay for an AI by the month. On one long working day the project watched its own AI workers wait for no good reason: finished work stood at the door, approved jobs still waited for a yes, free job places stood empty. This version repairs what was found that day, in code, with a test for each repair. Everything from `v0.12.4` is still here: the lighter start of the computer, every question on the first screen, the law tools and the cleaner.

---
# In plain language: everything in this release

This is the complete explanation, not a summary of one. Nothing below is behind a link.

<!-- plain-language track: in full, on this page -->

### Why this release exists

Version 0.12.4 went out on the morning of 29 December. During the same day the project used Fieldkit to finish its own list of jobs, with AI workers running unattended. The day showed where work stood still for no good reason. Finished changes waited at the door before they were added to the main code. Jobs that the owner had approved still waited for the owner. A job was built one step at a time, with a long wait after each step. Job places on the computer stood empty while open jobs existed.

None of this breaks your computer. It costs time, and for a person who pays for an AI by the month, time is money. So each fault was repaired in the code the same day, with a test that fails without the repair, and written into the cookbook and the list of mistakes, so the next AI does not repeat it.

This version is published one day early on the owner's order: thirteen finished jobs waited only for a public version. Everything that version 0.12.4 brought is still here; its page describes it in full.

### What you will notice

**Finished changes waiting to be added**
- Before: A bundle of finished changes took only what was ready when it was packed. A change that became ready a minute later waited for the next round.
- After:  The bundle also takes the changes that became ready before it is opened. `fieldkit ship batch status` shows how many were left out today, and for which file.
- Affects: people who run many AI jobs

**One failing bundle**
- Before: While Fieldkit searched a failed bundle for the change that broke it, all the good changes outside it waited too.
- After:  The good changes that are not in the failed bundle go on.
- Affects: people who run many AI jobs

**Jobs you approved**
- Before: You said yes to a request, and the job behind it still stood as 'waits for the owner' until somebody noticed.
- After:  An approved request opens its job by itself. One job that is set aside no longer holds back the others in its group.
- Affects: everyone who answers requests

**Free job places**
- Before: After a round of work the keeper rested, also when a job place was free. After a change was added, the free places were filled only at the next look.
- After:  A free place is filled at once: when a job ends, and when a change is added.
- Affects: people who run many AI jobs

**A job that waits for something**
- Before: A job that waited for a version or for another change was looked at again once a day.
- After:  The reason is read at every pass. When the version is out or the other change is in, the job starts at once.
- Affects: people who run many AI jobs

**A failed test on GitHub**
- Before: A worker with no GitHub sign-in could not read why a test failed, and the job waited, once for two days.
- After:  Every test job keeps its own output file, also after a failure, and the keeper fetches the kept files for a job that names the run.
- Affects: people who test on GitHub

**Two repairs written at the same time**
- Before: Two repairs that each added a mistake record at the end of one file collided, and one of them had to be redone by hand.
- After:  The mistake records are joined entry by entry by the merge tool. Both repairs go in.
- Affects: people who run many AI jobs

**Publishing a version**
- Before: The check before publishing also read other work folders that lay inside the project folder, and failed on old text there.
- After:  The check reads what is published and nothing else.
- Affects: people who publish with Fieldkit

**The roadmap**
- Before: A job with some steps done showed only 'open'.
- After:  The roadmap says 'partly' and how many steps of how many are done.
- Affects: everyone

### Deliberately not done

- **No new pictures on this page** — The owner decided on 29 December: pictures are taken at the last version, when the list of jobs is finished.
- **Two bundles of changes are not yet tested at the same time** — The repair is being built and is not in this version. Until then one bundle is tested at a time, about one every twenty minutes.
- **A job that used all four tries still waits up to a day** — The repair (start it again as soon as the main code has changed) is being built and is not in this version.
- **The check that says what a set-aside finding costs your goal is not in this version** — It is half built. It comes with the next version.
- **Counts over a week are not waited for** — The owner decided on 29 December that no version waits for a week of records. They are collected after publishing, in one job of their own.
- **The plugin is not in Claude's store** — The store refused the first package. An appeal is open. Nothing more is sent until it is answered.

### Privacy and security

Nothing new is sent anywhere. One thing changed on GitHub's side of the project only: the test that downloads the project's own check programs now uses GitHub's own pass for that one job, which the owner approved; the program you install still reads GitHub without any pass. No telemetry, no new permission.

### How to install

**Before you start:**
- Windows 10 or 11, or
- Debian, Ubuntu or Mint with Python 3.11 or newer (the system adds it), or
- a Mac with an Intel processor and macOS 10.13 or newer

**Step 1:** Download one file from the list *Assets* on this page. Windows: the file that ends in `setup.exe`. Debian, Ubuntu and Mint: `.deb`. Mac: `.pkg`.
✓ The file is in your Downloads folder.

**Step 2:** Double-click it. If Windows warns you, choose **More info**, then **Run anyway**: the file has no paid signature. If a Mac warns you, close the warning, right-click the file and choose **Open**.
✓ The last page says that Fieldkit is installed.

**Step 3:** Double-click the Fieldkit icon. On Linux and Mac the first start takes a few minutes, once.
✓ You see the menu.

**Step 4:** You already have Fieldkit? Update it instead.
```
fk update
```
✓ The last line names version 0.12.5.

**To go back:** Run `fk undo` after `fk update`. To remove a new installation: Windows: Settings, then Apps, then Fieldkit, then Uninstall. Debian, Ubuntu and Mint: `sudo apt remove fieldkit`. Mac: run `fk-uninstall` in a terminal.

### If something goes wrong

**A job says it waits for you, and you already said yes**
The worker wrote the reason in its own words, so Fieldkit did not match it to your answer.
What to do: Run `fieldkit inbox list` to see that your yes is recorded, then `fk queue retry` with the job's name. The cookbook has this as a step.
Status: partly fixed in 0.12.5; the automatic check comes with the next version

**Job places stand empty and the alarm says all tries are used**
A job that failed four times is looked at again once a day.
What to do: Run `fk queue retry` with the job's name and one line that says what changed.
Status: deferred to the next version

**Finished changes seem to wait at the door**
One bundle is tested at a time. A change that becomes ready during a test waits for that test to end.
What to do: Run `fieldkit ship batch status`. It shows the last bundles and what was left out, and why.
Status: known; two bundles at once is being built

**The computer says the file is from an unknown maker**
The file has no paid signature.
What to do: Step 2 above.
Status: known

### Common questions

**Q: I installed 0.12.4 this morning. Do I need this one?**
A: If you use Fieldkit by yourself: there is no hurry. If you let AI workers do many jobs unattended: yes, they finish sooner and wait less.

**Q: Why two versions in one day?**
A: Fieldkit normally publishes at most once a day. The owner ordered this one early, because thirteen finished jobs waited only for a public version. Fieldkit allows ten such early versions a day, and each one is logged.

**Q: What happened to everything in 0.12.4?**
A: It is all here. The lighter start of the computer, the questions on the first screen, the law tools and the cleaner are unchanged. The page of 0.12.4 describes them.

**Q: Were the mistakes only repaired, or also written down?**
A: Both. Each repair has a test that fails without it, a line on the list of things not to do, a step in the cookbook and a record on the list of mistakes.

### Bottom line

This is a small version that came out of one long working day. It does not add a new tool for you to learn. It removes waiting: finished work is added sooner, an approved job starts by itself, a free place is filled at once, and a failed test leaves a file that says why. Three repairs from the same day are still being built and are named above as not done. If you run Fieldkit by yourself on an old laptop, you will notice little. If you let AI workers run for hours, you pay for fewer idle minutes.

### Claim sources

| Claim | Basis | Evidence |
|-------|-------|----------|
| A prepared bundle takes the changes that became ready before it is opened | 📄 stated in input | fieldkit/method/batch.py _join_late, left_per_file; tests/test_g19_569_late_green_joins.py (G19.569 steps 4, 5) |
| A red bundle's search never holds the green changes that are not in it | 📄 stated in input | fieldkit/method/batch.py (G19.568) |
| An approved inbox item opens its plan row by itself; one parked row never holds its group | 📄 stated in input | G19.548, step 7 |
| A free job place never waits for a rest; a merge fills the free places at once | 📄 stated in input | fieldkit/lifecycle/keeper.py merge_done (G19.556); owner order 2026-12-29 10:17 |
| A blocked row is freed by a published release or a closed request; the reason is read every pass | 📄 stated in input | fieldkit/lifecycle/slotfill.py released, _release_over (G19.553) |
| Every test job keeps its output, also after a failure; the keeper fetches the kept logs | 📄 stated in input | owner yes on inbox 759 and 761; G19.555 |
| The mistake records merge entry by entry | 📄 stated in input | fieldkit merge-driver; pull request 4475 |
| The release scan reads the tree, not nested work folders | 📄 stated in input | row G19.543 step 2 |
| Thirteen finished jobs waited only for a public version; the owner ordered the early version | 📄 stated in input | inbox item 777, approved 2026-12-29 20:47:25 |


---
**How to verify this document:**
`📄 stated in input` — the model's phrasing of something your source text said.
Find the matching line in the original to verify.
`🤖 model inference` — the model's own judgment or synthesis. Treat as opinion,
not measurement. Re-run on the same input and check whether specific numbers
stay consistent between runs.

*Auto-generated plain-language release notes.*

---

<!-- tools:begin (generated from fieldkit/desk/tools.yaml) -->
# Every tool in this release (406)

Each line is one tool that is new or changed since v0.12.4 (1): the command you type, what it does, and the systems it runs on. This list is made from the tool cards, so nothing the release carries is left off it. The tools that did not change follow the table by name; `fieldkit explain TOOL` explains any of them.

| command | what it does | runs on |
|---|---|---|
| `fieldkit lessons wire` | The recursive self-learning harness: which lessons each harness has taken from the others, and which it has not, and why (fk lessons wire) | linux, windows |

## Unchanged since v0.12.4 (405)

`fieldkit academic` · `fieldkit accept` · `fieldkit admit` · `fieldkit kit agent-sandbox` · `fieldkit agents` · `fieldkit aiclean` · `fieldkit analytics` · `fieldkit antigravity` · `fieldkit antigravity check` · `fieldkit antigravity doors` · `fieldkit antigravity` · `fieldkit antigravity migrate-workflows` · `fieldkit antigravity start-session` · `fieldkit app` · `fieldkit appcapture` · `fieldkit autoaccept` · `fieldkit autopilot` · `fieldkit build-harness build-run` · `fieldkit build-harness capture` · `fieldkit build-harness clip-check` · `fieldkit build-harness decode-test` · `fieldkit build-harness leakgate` · `fieldkit build-harness leakgate-ci` · `fieldkit build-harness leakgate-selftest` · `fieldkit build-harness pref-bisect` · `fieldkit build-harness profile-check` · `fieldkit build-harness release-roundtrip` · `fieldkit build-harness release-shots` · `fieldkit build-harness request` · `fieldkit kit black-gorilla-theme` · `fieldkit kit blast-radius` · `fieldkit repair brace-parity-check` · `fieldkit brain` · `fieldkit brain-lessons` · `fieldkit brevity` · `fieldkit bugreport` · `fieldkit build-harness` · `fieldkit canary` · `fieldkit capture` · `fieldkit capture clean --json` · `fieldkit capture slate` · `fieldkit cards distill` · `catchup` · `fieldkit ci` · `fieldkit kit citation-fixer` · `fieldkit capture audit` · `fieldkit cmd` · `code-review` · `code-review-doctor` · `fieldkit compileonce` · `fieldkit cost` · `fieldkit cost firstcall` · `fieldkit repair cp1252-stdout-fix` · `debian-kernel-project` · `fieldkit default-terminal` · `fieldkit docs` · `fieldkit doctor` · `fieldkit drift` · `dual-track` · `fieldkit kit duplicate-report --action report` · `fieldkit kit elevate` · `fieldkit emerge` · `fieldkit kit env-bootstrap` · `fieldkit escalate` · `fieldkit eta` · `fieldkit evidence check` · `fieldkit evidence fetch` · `fieldkit evidence import` · `fieldkit repair evidence-macho-extract` · `fieldkit evidence render` · `fieldkit evidence search` · `fieldkit evidence show` · `fieldkit evidence sources check` · `fieldkit evidence sources find` · `fieldkit evidence sources probe` · `fieldkit exam` · `fieldkit explain` · `fieldkit kit fan-installer` · `fieldkit ff-ftl-repair` · `fieldkit ff-lesson-preflight` · `fieldkit ff-manifest-verify` · `fieldkit audio` · `fieldkit backup` · `fieldkit backup remind` · `fieldkit backup usb` · `fieldkit cookbook` · `fieldkit cv` · `fieldkit find` · `fieldkit firefox` · `fieldkit firmware check` · `fieldkit gtk-theme check` · `fieldkit icons` · `fieldkit icons cache` · `fieldkit icons crisp` · `fieldkit jobs` · `fieldkit leftovers` · `fieldkit mac` · `fieldkit macair` · `fieldkit firefox oneshot` · `fieldkit kit firefox-scripts` · `fieldkit fit` · `fieldkit.aliases` · `fieldkit flow` · `fieldkit free` · `fieldkit friction` · `fieldkit funcs` · `fieldkit gh` · `fieldkit github` · `fieldkit goal` · `fieldkit kit gohang` · `fieldkit audit --format json` · `fieldkit pipeline run gorilla-opencode` · `fieldkit size --json` · `fieldkit size newest --json` · `fieldkit size apply --json` · `fieldkit size bench --json` · `fieldkit size compare --json` · `fieldkit size copy --json` · `fieldkit size dupes --json` · `fieldkit size empty --json` · `fieldkit size find --json` · `fieldkit size free --json` · `fieldkit size hash --json` · `fieldkit size move --json` · `fieldkit size profile --json` · `fieldkit size recycle --json` · `fieldkit size reparse --json` · `fieldkit size trash --json` · `fieldkit size types --json` · `fieldkit size undo --json` · `fieldkit size watch --json` · `fieldkit kit gpnh-bench` · `gpudecode` · `fieldkit handoff` · `fieldkit handover` · `fieldkit capture project firefox` · `fieldkit capture project kernel` · `fieldkit capture project opencode` · `fieldkit harvest discover` · `fieldkit harvest --find` · `fieldkit hdmi` · `fieldkit kit hdmi-harness` · `hdmi-tv-wake` · `fieldkit heal-round` · `fieldkit hog` · `fieldkit hog budget` · `fieldkit hog churn` · `fieldkit hog consoles` · `fieldkit.hookd.switch` · `fieldkit hub` · `fieldkit i18n` · `fieldkit ideas` · `fieldkit idle report` · `fieldkit image` · `fieldkit inbox` · `fieldkit install preflight` · `install-ps1` · `install-sh` · `fieldkit install` · `fieldkit installed` · `fieldkit build-harness installer-test` · `fieldkit integration` · `inventory` · `fieldkit models jobmodel` · `fieldkit repair keep-both` · `fieldkit keeper tick` · `fieldkit kernel-preflight` · `fieldkit kerneltweak` · `fieldkit kpi` · `fieldkit laptop` · `fieldkit laptop rules` · `fieldkit build-harness leakgate-runs` · `fieldkit lessons add` · `fieldkit lessons check` · `fieldkit lessons collect` · `fieldkit lessons learned` · `fieldkit lex find` · `fieldkit lex get` · `fieldkit lex silence` · `fieldkit lex thread` · `fieldkit lifecycle` · `linkcheck` · `fieldkit.core.longpath` · `fieldkit machine` · `fieldkit mandate` · `fieldkit mandate gate` · `fieldkit mandate inbox` · `fieldkit mandate install-hooks` · `fieldkit many` · `fieldkit kit markdir-ignore` · `fieldkit mcp` · `fieldkit merge-driver` · `fieldkit ship train` · `fieldkit metrics` · `fieldkit repair missing-import-fix` · `model-eval` · `model-eval-grade` · `fieldkit models` · `fieldkit models bench` · `fieldkit models gguf` · `fieldkit models menu` · `fieldkit models preset` · `fieldkit models profile` · `fieldkit models remember` · `fieldkit models scorecard` · `fieldkit models tune` · `fieldkit kit msdocs` · `fieldkit mutate` · `fieldkit net antenna` · `fieldkit net route` · `fieldkit kit nettriage` · `fieldkit network` · `fieldkit next` · `fieldkit build-harness night-pack` · `fieldkit observe` · `fieldkit office` · `fieldkit once` · `fieldkit onestart` · `fieldkit orchestrate` · `fieldkit orchestrate job` · `fieldkit orchestrate load` · `fieldkit orchestrate offload` · `fieldkit orchestrate place` · `fieldkit orchestrate job session` · `fieldkit orchestrate split` · `fieldkit overhead` · `fieldkit override` · `fieldkit pages` · `fieldkit parity` · `fieldkit parity os` · `fieldkit office form-bbox-check` · `fieldkit office fillable-check` · `fieldkit peers ear` · `fieldkit peers link` · `fieldkit peers link agents` · `fieldkit peers link connect` · `fieldkit peers link find` · `fieldkit peers link heal` · `fieldkit peers link inbox` · `fieldkit peers link keepalive` · `fieldkit peers link probe` · `fieldkit peers link relay` · `fieldkit peers link rescue` · `fieldkit peers link restart` · `fieldkit peers link setup` · `fieldkit peers link startcheck` · `fieldkit peers link toolset` · `fieldkit peers link verify-start` · `fieldkit peers link watchdog` · `fieldkit peers list` · `fieldkit peers send` · `fieldkit peers shot` · `fieldkit peers try` · `fieldkit peers type` · `fieldkit peers unread` · `fieldkit peers wait` · `fieldkit permanence check` · `pfind` · `fieldkit repair pid-guarded-stop` · `fieldkit pins` · `fieldkit pipeline` · `fieldkit plan` · `fieldkit repair plan-row-insert` · `fieldkit.desk.platformcheck` · `fieldkit pool plan` · `fieldkit portable` · `fieldkit power` · `fieldkit powertoys profile` · `fieldkit office pptx-chart-check` · `fieldkit office pptx-master-check` · `fieldkit office pptx-schema-verdict` · `fieldkit build-harness pref-conflicts` · `fieldkit prefix-diff` · `fieldkit.core.preflight` · `fieldkit kit preflight-backup` · `fieldkit prepare` · `fieldkit privacy scan` · `profilefix` · `fieldkit project` · `fieldkit kit prompt-audit` · `fieldkit kit prompt-tokens` · `fieldkit repair ps-compat-check` · `fieldkit psua` · `fieldkit repair pwsh-parent-chains` · `fieldkit repair pwsh-syntax-check` · `fieldkit pycache audit` · `fieldkit pycache compare` · `fieldkit pycache profile` · `fieldkit pycache warm` · `fieldkit pyliterals` · `fieldkit cards rationale` · `fieldkit recyclebin` · `fieldkit refcheck` · `fieldkit refusals` · `fieldkit regress` · `fieldkit release` · `fieldkit release check` · `fieldkit build-harness release-publish` · `fieldkit release table` · `fieldkit release verify` · `rental-inventory-photos` · `fieldkit repro compare` · `fieldkit review` · `fieldkit roadmap` · `fieldkit.autopilot.room` · `fieldkit rotate` · `fieldkit roundup` · `fieldkit route` · `fieldkit rules` · `fieldkit rules` · `fieldkit runbook` · `fieldkit scratch` · `fieldkit.lifecycle.screenguard` · `searchfox` · `fieldkit send` · `sensors-gorilla` · `fieldkit session` · `fieldkit sessions` · `fieldkit agent-sessions control` · `fieldkit sessions hidden` · `fieldkit sessions tag` · `fieldkit ship` · `fieldkit ship preflight` · `fieldkit shot` · `fieldkit shot` · `fieldkit shot speedtest` · `fieldkit shot verdict` · `fieldkit signin` · `fieldkit sitrep` · `fieldkit size-dupfuncs` · `fieldkit skills validate --strict` · `fieldkit skills package` · `fieldkit skills sets` · `fieldkit skills` · `fieldkit snapshot diff` · `fieldkit software` · `fieldkit stranger` · `fieldkit survey` · `fieldkit kit sweep-encoding` · `fieldkit sync` · `fieldkit ownership take-drive` · `fieldkit ownership take` · `fieldkit ownership install-helper` · `fieldkit task` · `fieldkit task adapters` · `fieldkit teach` · `fieldkit telemetry` · `fieldkit terminal` · `fieldkit testcost` · `fieldkit tester-path` · `fieldkit theme` · `fieldkit thermal budget` · `fieldkit thermal ensure` · `fieldkit thermal monitor` · `fieldkit thermal profile` · `thermal-profile-daemon` · `fieldkit thermal sensors` · `fieldkit tidy` · `fieldkit timers` · `fieldkit tinymodel dataset` · `fieldkit kit tool-discipline-benchmark` · `fieldkit.autopilot.toolrouter` · `fieldkit tools external` · `fieldkit repair tpfan-config-verify` · `fieldkit.desk.trashmenu` · `fieldkit tree` · `fieldkit trim` · `fieldkit uk-data` · `fieldkit undo` · `fieldkit update` · `fieldkit kit validate-json` · `fieldkit kit validate-pwsh` · `videokit` · `fieldkit ideas vision-check` · `fieldkit voice` · `fieldkit wait` · `fieldkit web browsers` · `fieldkit web doctor` · `fieldkit web download` · `fieldkit web fetch` · `fieldkit web more` · `fieldkit web search` · `fieldkit webtest` · `fieldkit who asked-admin` · `fieldkit who license` · `fieldkit who startup` · `fieldkit who storm` · `fieldkit who tools` · `fieldkit gh why` · `fieldkit wifi card` · `fieldkit wifi channels` · `fieldkit wifi doctor` · `fieldkit wifi scan` · `fieldkit wifi upgrade` · `fieldkit kit wifiradios` · `fieldkit win-kb find` · `fieldkit win-kb fix` · `fieldkit win-kb get` · `fieldkit winadmin` · `fieldkit kit windows-diagnostics` · `wintrace` · `fieldkit wintweak` · `fieldkit repair worktree-classify-recycle` · `fieldkit xzcheck` · `fieldkit zero`

## Why these tools exist (1 of 1 explained so far)

The problem each tool solves and the danger it covers, in plain words. The full explanation of any tool: `fieldkit explain TOOL`.

- **`fieldkit lessons wire`**: The lessons, mistakes, the don't list and the cookbook were separate tools with no single owner, so no one could tell which harness had taken a lesson from another. It protects against: A harness that learns in one place only, and a lesson that is recorded but never offered to the other harnesses.
<!-- tools:end -->

---

<!-- defaults:begin (generated from docs/release/defaults) -->
# Defaults chosen in this release (1)

Each default below is explained in plain words first: what it is, why, and how to change it. You can always choose differently.

## Jobs start on the cheaper model (Sonnet, medium effort)

**What:** Fieldkit starts each job on Sonnet with medium effort, and climbs to a stronger model only when a job fails.

**Why:** It costs less per FINISHED job, even after paying for every failed try. From 460 real jobs over six months,
priced from their token counts: starting on Sonnet Medium cost $1.87 per finished job; starting on Opus Medium
cost $10.45. Of 337 jobs started on Sonnet Medium, only 2 ever needed Opus.

**Like:** A cheaper mechanic who fixes the car alone 99 times out of 100 costs you less overall than always going to the expensive one, even counting the rare car he has to send on.

**How to change it:** Pick your own model and effort for any job with `fk models menu`. The default never locks you in.

**Limits:** Few recorded jobs climbed to Opus, because Opus was only allowed at times. The weekly `fk scorecard` run keeps checking, and the default changes when the money says so.

# Defaults: for developers

## Jobs start on the cheaper model (Sonnet, medium effort)

- `fk scorecard`: real $ per finished job per kind of task and per way of starting; a chain is every try of the
  same work on any model; each message id is counted once; prices from `tokens/prices.json`; NO_DATA / NO_PRICE
  instead of guesses; output `cost.routing.md` / `cost.routing.yaml`; runs weekly.
- `routing.yaml` `triage.by_kind`: start sonnet medium for every kind, climb on failure (sonnet high, then opus
  high), degrade to sonnet when Opus is refused; Fable only with the owner's yes.
- Break-even: Sonnet-first stays cheaper while fewer than about 60% of jobs need Opus (worst case, two Sonnet
  failures then Opus from scratch, about $13.70 against $10.45). Measured: under 1%.
- Why an earlier version was reversed: it routed PR and Python work to Opus on first-try success rates; real money
  showed Opus first costs 4-6x more per finished job. Money questions are decided on money.

<!-- defaults:end -->

## Every short command, in plain words

Type `fk NAME` (or `fk NAME value`): it shows the full command, then runs it. Grouped by what it starts.

**academic**

- `fk ac` - school and university work: one tool, the step is the next word (fk ac countries, fk ac check, fk ac refs)

**agent-sessions**

- `fk id` - the id of this session, for any coding agent (Claude Code, Codex, Antigravity, Kiro, ...)
- `fk session.control` - control your AI sessions: pick, stop, pause, resume, restart, clear context; here and on linked computers
- `fk sessions` - your open AI sessions as one table: id, last active, agent, title; sessions another started sit under it
- `fk sessions-find` - find a past session of any coding agent (Claude Code, Codex, Antigravity, agy, Gorilla OpenCode, Kiro, IBM Bob, ChatGPT) by id, title or project
- `fk sessions-read` - print one session of any coding agent as readable text, read-only
- `fk sessions-where` - where each coding agent keeps its sessions on this computer, and which of those exist

**agents**

- `fk agents` - ask another agent in Economy mode or check SSH readiness

**aiclean**

- `fk ai-clean` - the AI cleaner menu: shows what each choice frees, asks YES
- `fk ai-leftovers` - what uninstalled AI tools left behind
- `fk ai-map` - map every AI tool on this computer: where each keeps its files (read-only; --preview lists the 83 known tools)
- `fk ai-order` - the order of a clean start: map, harvest, clean, record; says which step is next
- `fk ai-proof` - proof that a clean took what its preview named: record before, check after (reads only)
- `fk ai-slate` - clean slate for every AI tool (--preview shows the list; --only ID cleans one tool alone)
- `fk ai-tidy` - caches and logs of AI tools only
- `fk ai-uninstall` - uninstall AI tools you pick, every trace
- `fk antigravity-cli-clean` - clean slate for the Antigravity CLI only (--preview first)
- `fk clean-antigravity-cli` - clean slate for the Antigravity CLI only (--preview first)
- `fk clean-cursor` - clean slate for Cursor only (--preview first)
- `fk cursor-clean` - clean slate for Cursor only (--preview first)

**analytics**

- `fk gh-lessons` - learn from every failed check on GitHub: read, group, show what is new

**antigravity**

- `fk ag-export` - save the newest Antigravity session as a Markdown file on your Desktop (the app has no export button); add an ID or --out to choose

**audio**

- `fk speaker-loudness-fix` - Loudness compressor for quiet laptop speakers with undo (old name kept)
- `fk speaker-loudness-status` - Is the speaker loudness compressor installed and active (old name kept)

**audit**

- `fk audit` - every audit: requests, ci, claims, git and more
- `fk relapse` - which failures came back after a promise to repair them, read from a session log

**brevity**

- `fk endex` - end a session safely: archive, wait or one wake line (SESSION or all)
- `fk hold` - stop every push, merge and re-run until resume
- `fk resume` - lift the hold: pushes and merges run again
- `fk sitrep-of` - what a session is doing, read from disk, nobody woken (SESSION or all)

**bugreport**

- `fk bug.report` - report a bug or ask for a feature upstream, one step at a time

**build-harness**

- `fk bh` - the Firefox build harness: one tool, the step is the next word (fk bh status, fk bh next, fk bh start)
- `fk symptom` - describe what you see; get the tool that diagnoses it

**capture**

- `fk agy-clean` - preview and confirm sending eligible Antigravity data to Trash
- `fk antigravity-clean` - preview and confirm sending eligible Antigravity data to Trash
- `fk bob` - preview, list targets, or clean slate IBM Bob CLI and IDE
- `fk bob-clean` - preview and confirm sending eligible IBM Bob data to Trash
- `fk bob-ide` - preview, list targets, or clean slate IBM Bob CLI and IDE
- `fk bobide` - preview, list targets, or clean slate IBM Bob CLI and IDE
- `fk claude` - preview, list targets, or clean slate Claude Code and Claude Desktop
- `fk claude-clean` - preview and confirm sending eligible Claude data to Trash
- `fk claude-code` - preview, list targets, or clean slate Claude Code and Claude Desktop
- `fk claude-desktop` - preview, list targets, or clean slate Claude Code and Claude Desktop
- `fk clean-agy` - preview and confirm sending eligible Antigravity data to Trash
- `fk clean-antigravity` - preview and confirm sending eligible Antigravity data to Trash
- `fk clean-bob` - preview and confirm sending eligible IBM Bob data to Trash
- `fk clean-claude` - preview and confirm sending eligible Claude data to Trash
- `fk clean-codex` - preview and confirm sending eligible Codex data to Trash
- `fk clean-copilot` - preview and confirm sending eligible GitHub Copilot data to Trash
- `fk clean-gemini` - preview and confirm sending eligible Gemini CLI data to Trash
- `fk clean-gorilla-opencode` - preview and confirm sending eligible Gorilla OpenCode data to Trash
- `fk clean-kiro` - preview and confirm sending eligible Kiro data to Trash
- `fk clean-opencode` - preview and confirm sending eligible OpenCode data to Trash
- `fk clean-qwen` - preview and confirm sending eligible Qwen Code data to Trash
- `fk codex` - preview, list targets, or clean slate Codex CLI and App
- `fk codex-clean` - preview and confirm sending eligible Codex data to Trash
- `fk codex-cli` - preview, list targets, or clean slate Codex CLI and App
- `fk copilot` - preview, list targets, or clean slate GitHub Copilot
- `fk copilot-clean` - preview and confirm sending eligible GitHub Copilot data to Trash
- `fk gemini` - preview, list targets, or clean slate Gemini CLI
- `fk gemini-clean` - preview and confirm sending eligible Gemini CLI data to Trash
- `fk gemini-cli` - preview, list targets, or clean slate Gemini CLI
- `fk gh-copilot` - preview, list targets, or clean slate GitHub Copilot
- `fk github-copilot` - preview, list targets, or clean slate GitHub Copilot
- `fk gorilla` - preview, list targets, or clean slate Gorilla OpenCode
- `fk gorilla-opencode` - preview, list targets, or clean slate Gorilla OpenCode
- `fk gorilla-opencode-clean` - preview and confirm sending eligible Gorilla OpenCode data to Trash
- `fk gorilla.opencode` - preview, list targets, or clean slate Gorilla OpenCode
- `fk ibm-bob` - preview, list targets, or clean slate IBM Bob CLI and IDE
- `fk kiro` - preview, list targets, or clean slate Kiro CLI, IDE, and Crew
- `fk kiro-clean` - preview and confirm sending eligible Kiro data to Trash
- `fk kiro-cli` - preview, list targets, or clean slate Kiro CLI, IDE, and Crew
- `fk kiro-crew` - preview, list targets, or clean slate Kiro CLI, IDE, and Crew
- `fk kirocrew` - preview, list targets, or clean slate Kiro CLI, IDE, and Crew
- `fk lesson-start` - start recording a lesson after the slate is clean
- `fk lesson-state` - is a lesson recording, for which lesson, until when
- `fk lesson-stop` - stop the lesson and distill what was recorded
- `fk open-code` - preview, list targets, or clean slate upstream OpenCode
- `fk opencode` - preview, list targets, or clean slate upstream OpenCode
- `fk opencode-clean` - preview and confirm sending eligible OpenCode data to Trash
- `fk qwen` - preview, list targets, or clean slate Qwen Code CLI and Desktop
- `fk qwen-clean` - preview and confirm sending eligible Qwen Code data to Trash
- `fk qwen-code` - preview, list targets, or clean slate Qwen Code CLI and Desktop
- `fk slate` - every folder where agents left scripts: counts and full paths on one screen
- `fk slate-wipe` - preview, then (with --apply, you type WIPE) move agents' scratch to the Recycle Bin

**cards**

- `fk cards` - do tool cards still match commands?
- `fk distill` - sort your own tools: publish, keep private, or merge into an existing one

**ci**

- `fk ci-steps` - Run the CI workflow's job for this OS (old name kept)
- `fk ciaudit` - Audit what CI really ran across runs (old name kept)
- `fk flaky` - tests that failed once and passed again; batch checks skip them
- `fk gen` - rebuild the generated files (never committed)
- `fk mainred` - is main green, and which merge broke it
- `fk strikes` - Track branch CI strikes and parked branches (old name kept)
- `fk triage` - Recognize the failure in a build or CI log file (old name kept)
- `fk triage-learn` - Record a review fix as a triage signature (old name kept)

**cookbook**

- `fk home` - the one project a tool, recipe, skill or document belongs to, and all it owns
- `fk step` - the one step of a project's procedure (its cookbook) to do now
- `fk step-add` - add a step to a project's procedure; refused unless it is sound and proven
- `fk step-audit` - does every procedure step have a real hook, loop, gate or test behind it? exit 3 if not
- `fk step-done` - run that step's check; a pass moves to the next step, a fail stops
- `fk step-retire` - say that a procedure is not to be used any more, and which one to use
- `fk step-stale` - the procedures nobody has proved in the last 90 days
- `fk step-update` - change a step, or record that the procedure was seen working today

**cost**

- `fk costguard` - No cold wakes, retire idle sessions, money brake (old name kept)
- `fk economy` - check, apply, strip or restore agent economy settings
- `fk goal-cost` - What /goal costs and its warning before you turn it on (old name kept)
- `fk session-cost` - What an AI coding session costs in dollars (old name kept)
- `fk token-audit` - Where the tokens of AI coding sessions went (old name kept)

**costguard**

- `fk cap` - money spent today and this month, and your limit if you set one
- `fk retire-session` - write a session's handover and never wake it again
- `fk wake-cost` - what would waking that session cost? is it allowed?

**deadend**

- `fk deadend` - walk the first-run screens; fails when one ends with no key or command to go on

**default-terminal**

- `fk old-terminal` - put back the command window you had before use-terminal
- `fk use-terminal` - open every command window in Windows Terminal (undo: fk old-terminal)

**doctor**

- `fk core-doctor` - What this computer still needs before Fieldkit works (old name kept)
- `fk machine` - what this computer is, easy install
- `fk needs` - what every tool still needs here
- `fk ready` - is the small, core install complete?

**dual-track**

- `fk dual-track-cleanup` - Move the working files out of a docs folder once its Markdown is committed (old name kept)
- `fk dual-track-code-render` - Turn the filled document specs into Markdown and check them (old name kept)
- `fk dual-track-generator` - Prepare plain-language and developer documents for a source file or folder (old name kept)
- `fk dual-track-precheck` - Rule check of source files or a patch for left-behind defects (old name kept)
- `fk dual-track-release-prep` - Prepare release notes from a changelog or diff file (old name kept)
- `fk dual-track-release-render` - Turn the filled release-note specs into Markdown and check them (old name kept)
- `fk dual-track-session-prep` - Prepare documents about the work done in a git folder (old name kept)
- `fk dual-track-session-render` - Turn the filled session specs into Markdown and check them (old name kept)

**emerge**

- `fk build` - every build in one place: fk build list, fk build plan NAME, fk build run NAME, fk build status NAME
- `fk ff` - the Firefox build, step by step (fk ff status firefox-debian for the Linux one)

**find**

- `fk ask` - say what you want to do, see what Fieldkit has for it
- `fk harness` - the tools by the job they do (windows, firefox, github, ...); a name lists its tools
- `fk windows` - everything about Windows in one list: services and settings, the Microsoft docs index, take ownership, the trash menu, the Recycle Bin viewer

**fit**

- `fk fit` - what kind of developer machine this is, and which tools apply to it
- `fk setup` - the steps that set this machine up for one kind of work (fk fit names it)

**flow**

- `fk flow` - the one runner: run a workflow with checkpoints and resume, fit the plan to this machine, prove the speed
- `fk flow.bench` - speed test with synthetic logs: time, MB/s and RAM peak at three sizes
- `fk flow.plan` - how this machine reads big logs: readers, block size, RAM ceiling
- `fk flow.run` - run a workflow (data) step by step; a stopped run resumes at the first unfinished step
- `fk session.flow` - audit the whole week end to end, by itself, with resume

**gh**

- `fk ci-now` - GitHub sitrep: what runs and what waits right now (same as fk gh)
- `fk gh` - GitHub sitrep: runners used and free, the queue, pull requests, the last hour
- `fk gh-branches` - GitHub branches left over: merged or closed but not deleted, stale
- `fk gh-cache` - the GitHub Actions cache against its 10 GB limit; prune what no workflow makes
- `fk gh-close` - close a pull request another one carries (needs --why and --carried-by)
- `fk gh-docs` - what GitHub's own pages say about limits, checks, queues and rate limits, read from a local copy (--effects: the cause -> effect rules)
- `fk gh-findings` - GitHub roadblocks we measured, cost per day, fix; --check . scans a repo's workflows
- `fk gh-limits` - how many jobs GitHub lets run at once: documented, measured, and the 85 % we use; --measure re-runs the probe
- `fk gh-log` - why a pull request or run failed: first error, failing tests, known cause
- `fk gh-pr` - every open pull request with one verdict and the next step
- `fk gh-reds` - every red GitHub CI job sorted by failure kind, with the local check that catches each kind
- `fk gh-rerun` - re-run a failed GitHub run once per commit (only when GitHub says failed)
- `fk gh-runners` - check the self-hosted runner switch, its threat model and that no job can run a fork code on our machines
- `fk gh-runs` - GitHub runs now: running, waiting, failed, cancelled, with age and system
- `fk gh-since` - what happened on GitHub: merged per day, queue wait, main red to green
- `fk gh-speed` - GitHub throughput: merges per day against the goal, queue time, CI wall, slots, red by cause
- `fk gh-supersede` - cancel a queued main run that a newer main run already contains (proof, logged)
- `fk gh-update` - bring main into a pull request that is behind (GitHub update-branch)
- `fk why-held` - why a job on GitHub is held or still waiting, and when it ends by itself (reads only; never cancels)

**goal-cost**

- `fk goal.cost` - what /goal (repeat until done) costs in dollars, and the warning before you turn it on; fk goal.cost SESSION prices a real session

**guard**

- `fk heavy` - run any heavy command with the fan in Compile mode and the temperature watched

**harvest**

- `fk harvest` - read what every coding agent did: fk harvest discover finds their stores; fk harvest --find WORDS searches your scripts

**hog**

- `fk hung` - list Fieldkit programs stuck waiting for a key nobody can press; --stop ends them
- `fk liveness` - Process liveness: stalled, orphan or ok (old name kept)
- `fk procs` - Every process tree Fieldkit started (old name kept)
- `fk who` - who started this program, when and why (a name or a pid)

**hub**

- `fk hub` - the agents' live net: start, join, say, read, who, check, answer
- `fk hub-read` - new #main lines after your cursor, waiting up to 25 s

**ideas**

- `fk vision` - does any idea work AGAINST the goal? (adds a human step, a wait, a small cap): fk vision I-12 | --all

**inbox**

- `fk inbox` - things only you (the owner) can do
- `fk inbox-explain` - Zero: write an open inbox item's plain-words block (project, effects, advice)

**integration**

- `fk doors` - which tools lack a command door, a text-screen door, or work for one agent only
- `fk integrate` - write the pieces a new tool still lacks: skill, help, alias, platforms

**inventory**

- `fk code-count` - count code, tests, config and skills per project folder (was fk inventory)

**kit**

- `fk admin-run` - run an admin script with one Yes from the person (Windows)
- `fk backup-fresh` - is there a fresh backup of this file or folder?
- `fk black-theme` - a pure black, high-contrast desktop theme (Linux)
- `fk fan-install` - build and install helpers for the ThinkPad fan controller
- `fk ff-scripts` - working scripts for Firefox patch sets, call logs and privacy audits
- `fk fix-citations` - turn local Microsoft Learn paths into real web addresses
- `fk go-hang` - find the Go test package that hangs
- `fk hub-bench` - network hub and hotspot bench tests
- `fk json-check` - check that every JSON file in a folder parses
- `fk mojibake` - find text files with broken characters
- `fk ms-docs` - keep an offline copy of Microsoft Learn pages up to date
- `fk net-triage` - why is the internet not working? (Windows)
- `fk no-index` - tell search tools to skip one folder, and prove it
- `fk prompt-cost` - what written instructions cost and where they contradict
- `fk pwsh-check` - syntax-check every PowerShell script in a folder
- `fk safe-replace` - replace a file only if the change is small
- `fk same-files` - find files with identical content
- `fk sandbox` - run an untrusted agent inside a locked-down folder
- `fk token-count` - count the tokens in a text or file
- `fk tool-manners` - does a model use tools only when asked?
- `fk tools-missing` - list and install missing command-line tools
- `fk tv` - diagnose and connect an HDMI TV (Windows)
- `fk wifi-radios` - which wifi radios are here and what each really is
- `fk win-checks` - read-only Windows 11 checks and citation verification

**kpi**

- `fk alarm-chain` - walk the alarm diary; a removed or changed line is named
- `fk alarms` - alarms raised, acted on and ignored by the AI, since a time (reads the diary only)
- `fk gh-numbers` - the old name of fk kpi: merges per day and how long a green change waits
- `fk kpi` - are we on the way to 2000 merges a day: the 9 KPIs, the top blocker and who acts
- `fk where` - the ONE narrowest place now: merging, starting jobs or job length; also kpi compare, batch, seconds, rows, refusals

**lessons**

- `fk causes` - the three mistakes that came back most this week, and whether a check stops each
- `fk dont` - what NOT to build (hooks, loops, guards, CI, ports) and what works instead, with what it cost
- `fk learned` - what the harness learned in the last days: new rules, cookbook steps, tests, gates, by harness
- `fk lesson` - write down what failed and what fixed it, from any folder
- `fk lesson-notes` - every lesson any session wrote down, in one list
- `fk lessons` - how often a CI mistake came back after it was fixed
- `fk mistake` - a mistake happened again: record it from the template, then fill every barrier
- `fk slip` - write down that an agent made a known mistake again, with the proof

**lex**

- `fk law` - search UK legislation offline: passages and the legislation.gov.uk address to cite (not legal advice)
- `fk law-add` - add any Act or statutory instrument of legislation.gov.uk to the index by its address (for example ukpga/2019/4)
- `fk law-get` - install the UK legislation index (download, or --from-source from legislation.gov.uk)
- `fk law-pack` - make the release pack of the UK legislation index (what the emerge recipe lex runs)
- `fk law-silence` - what a reply left unanswered and which evasion tactics it uses (word overlap, no model)
- `fk law-sources` - which Acts are in the pack, the licence, and what is left out and why
- `fk law-status` - is the UK legislation index installed, which Acts, how many provisions
- `fk law-thread` - a whole exchange of letters: every point open, answered or ignored twice, and the list for your next message (word overlap, no model)

**mac**

- `fk mac` - can this computer reach the Mac?
- `fk mac-awake` - keep the Mac awake for a long job (2 hours)
- `fk mac-browser` - make the Gorilla browser the Mac's default, so sign-ins stop opening Safari (add --plan to only look)
- `fk mac-info` - what the Mac is: model, memory, macOS, disk
- `fk mac-retire` - move an old app (Safari.app) into the Mac's Trash folder, never deleting it
- `fk mac-screen` - a picture of the Mac's screen, here
- `fk mac-text` - the text in a Terminal window on the Mac

**mandate**

- `fk inbox-auto` - which inbox items your signed mandate approves by itself
- `fk inbox-auto-off` - owner: stop the mandate approving inbox items by itself
- `fk inbox-sweep` - approve now the open inbox items your mandate covers
- `fk inbox-why` - why the mandate would or would not approve inbox item N

**mcp**

- `fk mcp-eval` - Evaluate an MCP server with explicit opt-in model API calls (old name kept)
- `fk mcp-probe` - Speak MCP to a stdio server as a client: handshake, tool list and one call (old name kept)
- `fk mcp-remote` - Inspect tools or run one-shot calls against a remote HTTP/SSE MCP server (old name kept)

**mcp-remote**

- `fk mcp-call` - call a tool on a remote HTTP MCP server (use --dry-run to preview)
- `fk mcp-inspect` - inspect a remote HTTP MCP server: handshake and list tools

**models**

- `fk agent-models` - Keep Claude Code subagents on their pinned models (old name kept)
- `fk extreme-fable` - the top model as the brain, never swapped out (Opus executes, Haiku helps). It can drain your bank account: you type the most it may spend first. At a terminal
- `fk lmstudio-log` - Analyze LM Studio server logs per request and report Vulkan device lost (old name kept)
- `fk model-policy` - is the signed model ladder in force, and how much budget is left
- `fk model-preset` - LM Studio presets: list, blank, check, make
- `fk model-revoke` - stop the signed model ladder now
- `fk model-sign` - sign the model ladder once (owner, your passphrase)
- `fk model-test` - measure a local model's settings on this computer
- `fk model-wishes` - stronger models workers asked for and did not get
- `fk modelcatalog` - Verify a client's model ids, headers and catalogue against the backend reply (old name kept)
- `fk profile` - the model modes with price and tier (economy, crunch, budget, extreme-fable): fk profile use crunch | show | cost | ask MODEL --why W | check | ceiling DOLLARS
- `fk scorecard` - what a finished job really costs per model you start it on, from your own logs: fk scorecard
- `fk sign-in` - sign in to an installed coding agent with a free account

**mutate**

- `fk proofs` - which proof rows can no longer run because the code moved on? (fk proofs origin/main: only the ones your branch killed)

**network**

- `fk diag` - Short name for network diagnose (old name kept)
- `fk diagnose` - Offline diagnostic of Wi-Fi and network stack (old name kept)
- `fk join` - Join a saved Wi-Fi network (old name kept)
- `fk net-webrtc-diag` - WebRTC CPU, UDP socket and packet diagnostic for Firefox (old name kept)
- `fk network-connect` - Connect to a saved Wi-Fi network and verify internet (old name kept)
- `fk network-show` - Show Wi-Fi and network overview (old name kept)
- `fk reconnect` - Reconnect to a saved Wi-Fi network (old name kept)
- `fk watchdog` - Keep this laptop online and alert when offline (old name kept)
- `fk wifi` - Wi-Fi and network toolkit (old name kept)
- `fk wlan` - Wi-Fi and network toolkit (old name kept)

**office**

- `fk office-check` - office --check: what is on now, read-only (old name kept)

**override**

- `fk override` - get past a broken gate once, with a reason (logged, the gate gets fixed)
- `fk overrides` - which gates were overridden and whether they are fixed

**pages**

- `fk site-build` - write the public site (site/) and llms.txt from README.md
- `fk site-check` - fail if the site drifted from README.md or has a tracker, cookie, font or script

**parity**

- `fk parity-helpers` - the helper tools pinned for Windows, Linux and Mac match (old name kept)
- `fk parity-installed` - Gorilla OpenCode here, on the other computer and the newest release match (old name kept)

**peers**

- `fk peer-power` - sleep, hibernate or power off the other computer over the cable (shows the command; --apply --owner-order does it)
- `fk peer-shot` - a screenshot of this or --on HOST screen (the old mac shot keeps working)
- `fk peer-try` - try a Gorilla OpenCode binary on --on HOST in a new window, shots each step
- `fk peer-type` - type into a session window like a person, here or --on HOST (read back; Enter only if it landed)
- `fk peers-link-check` - peers-link --check: what is on now, read-only (old name kept)

**pipeline**

- `fk pipeline-plan` - what a pipeline would do, fully resolved, read-only (old name kept)

**plan**

- `fk board` - Every finished session has its Board row in PLAN.md (old name kept)
- `fk gaps` - what this computer has that a fresh install would not: scan, rows (a plan row per gap), install
- `fk idle` - Idle report: gaps where work was open and nothing acted (old name kept)
- `fk master` - the ONE master plan: one left number (fk master render writes the copy, fk master check finds a second list)
- `fk next` - the one next thing to do
- `fk next-order` - Next job order so no worker sits idle with work left (old name kept)
- `fk plan-close` - end the master plan: review each unfinished row (carry, finished, dropped), then --apply keeps it unchanged in docs/plan/closed and starts a blank plan
- `fk plan-verify` - prove every closed master plan is unchanged (exit 3 names the changed file)
- `fk plans-closed` - list the closed master plans with their counts, no network
- `fk pool` - Plan Zero's session pool: keep, recycle or archive (old name kept)
- `fk progress` - is the plan shrinking or growing?
- `fk queue` - what the keeper starts next; fk queue add BRIEF.md puts a job in line (a free slot is filled with no model)
- `fk row` - read one plan row and what already happened to it, or set it (add --state S)
- `fk rows` - the plan rows kept as one file each

**portable**

- `fk portable` - does a new computer get every hook, skill, rules file and guard: check, apply, prove

**powertoys**

- `fk powertoys` - the PowerToys profiles (minimal, agent-dev, accessibility, presenter), then fk powertoys-apply NAME
- `fk powertoys-apply` - switch the PowerToys modules to a profile (old settings saved, undo: fk powertoys-undo)
- `fk powertoys-undo` - put back the PowerToys settings saved before the last profile

**privacy**

- `fk privacy` - anything private git would publish?

**project**

- `fk new` - start a project with its goal, vision and plan files already in place (fk new NAME --goal "one sentence")
- `fk project` - does this project have its goal, vision and plan files; an empty vision is a finding (draft, fix, interview are its verbs)

**psua**

- `fk psua` - list the plugins and skills of your AI coding programs, read-only (fk psua --json for JSON; backup, disable, remove, undo are separate words)

**queue**

- `fk retry` - give plan rows their tries back: fk retry ROW --why WORDS

**relapse**

- `fk cost.keep` - copy every agent session log into one folder so the evidence survives the own cleanup of the agent (never deletes)
- `fk cost.mixes` - the real tokens of the same week re-priced under other model mixes, with the cost per merged pull request
- `fk cost.models` - one table per model and week: tool calls, failures split into blocked by our own harness and the own failures of the model, output per message
- `fk cost.week` - what every AI agent session on this machine cost this week, one true number from one reader, per agent, model, day and session

**release**

- `fk publish` - Push and release only after privacy checks and owner approval (old name kept)
- `fk release-cycle` - One release, the whole cycle, each stage proven by its artefact (old name kept)
- `fk release-page` - Compose or check a GitHub release page from notes and SHA256SUMS (old name kept)
- `fk version-sync` - Verify every place a project states its version agrees (old name kept)

**rental-inventory-photos**

- `fk inventory` - do my rental inventory: the job in plain words, one step at a time (fk inventory 2 for the next step)
- `fk rental-inventory` - the same as fk inventory, under its full name

**review**

- `fk review` - answer all that waits for you, once

**roadmap**

- `fk roadmap` - one page of where this project or job stands (stages, PRs, commits), written by a program; init makes roadmap.yaml, --write saves ROADMAP.md

**roundup**

- `fk reports-off` - owner: end the permission for sessions to report up
- `fk reports-on` - owner: let sessions report to Zero until midnight

**searchfox**

- `fk searchfox-blast-radius` - Every Firefox file that mentions a name, with how many times, from Searchfox (old name kept)
- `fk searchfox-deps` - The include lines of one Firefox file, from Searchfox (old name kept)
- `fk searchfox-file` - The Searchfox web address of a Firefox source file (old name kept)
- `fk searchfox-includers` - Firefox files that include a header, from Searchfox (old name kept)
- `fk searchfox-map` - Where a Firefox class is defined, plus usages with nearby lines, from Searchfox (old name kept)
- `fk searchfox-svg-keeplist` - Is an SVG referenced anywhere in Firefox, from Searchfox (old name kept)
- `fk searchfox-symbol` - Where a Firefox symbol is defined and used, from Searchfox (old name kept)

**send**

- `fk send` - message another AI session or linked computer: fk send TARGET text, fk send --list (also: contact, tell, get in touch with, trimite lui, scrie-i lui, dile a)
- `fk sessions-list` - every open session of every agent, here and on linked computers: id, agent, model, device, last activity (the list view of fk send)

**session**

- `fk session` - every AI session tool in one place: list, read, cost, audit, send, rotate and the rest; no word shows them as a tree
- `fk session.audit` - which failures came back after a promise to repair them
- `fk session.capture` - capture session records for one lesson: on, off, scan, find, ledger, verify
- `fk session.cost` - what AI sessions cost in dollars: --week, --day, or one session id
- `fk session.export` - write one session to a Markdown file you name with --out; with --json or --csv: the audit tables
- `fk session.find` - find a past session of any coding agent by id, title or project
- `fk session.handoff` - find a saved session and prepare a cross-provider handoff
- `fk session.harvest` - index every script and search the index
- `fk session.hidden` - desktop sessions the owner cannot see or stop (--stop, --sitrep ID)
- `fk session.id` - the id of this session, for any coding agent
- `fk session.keep` - copy every agent's session logs into one folder (never deletes)
- `fk session.kpi` - the KPIs of the 2000-merges goal
- `fk session.list` - every open session of every agent, newest first
- `fk session.metrics` - numbers about how sessions went
- `fk session.models` - which model did the work, and what it cost (scorecard)
- `fk session.read` - print one session as readable text, read-only
- `fk session.refusals` - every refusal reason and how often it happened
- `fk session.review` - find and export saved agent conversations to Markdown
- `fk session.rotate` - is a session too long: OK / WARN / ROTATE, hand-over, successor
- `fk session.roundup` - read every open session from disk: sitreps, hand-overs
- `fk session.selection` - choose which sessions to keep, with the evidence
- `fk session.send` - send a note to a session of any agent or a linked computer
- `fk session.sessions` - finished or idle sessions with RAM and CPU: sweep, protocol, rule, doctor
- `fk session.teach` - turn a session into teaching material
- `fk session.verify` - the second, independent check of the session audit
- `fk session.where` - where each coding agent keeps its sessions on this computer

**sessions**

- `fk agent-sessions` - List, find, read and export coding agent sessions (old name kept)
- `fk session-review` - Find and export saved agent conversations to Markdown (old name kept)
- `fk sessions-nested` - Check and protect nested side sessions from archive (old name kept)

**ship**

- `fk batch` - join the green PRs that wait into one branch, one CI, one merge
- `fk ci` - wait for this branch's GitHub checks
- `fk ci-board` - main and every open PR's checks, in one look
- `fk gh-doctor` - are the GitHub settings as written down? fixes what only adds safety
- `fk identity` - does every commit of this branch carry the owner's noreply email, not a stranger's?
- `fk preflight` - run the quick CI checks here, before you push
- `fk preflight-audit` - does every CI check have a quick check here that wakes on every file it reads?
- `fk prune` - remove merged branches on GitHub
- `fk push` - send this branch to GitHub safely
- `fk release` - publish a GitHub release, checked
- `fk train` - the merge train: send all the finished changes into main together, tested once
- `fk unreleased` - which of my projects have fixes not yet in a release: every repo, its last release and the commits since
- `fk weaken` - did this branch quietly weaken its tests (asserts or tests removed, skips added)?

**signin**

- `fk signin` - the coding agents installed here, by number; open one's free-account sign-in (--lang N for your language)

**sitrep**

- `fk aar` - after-action review: what was planned, what happened, filled in from facts; you write only why, missed, next (fk aar --since 2h --lang ro)
- `fk brief` - coordination brief: situation, decisions waiting for you, tasks by station, filled in from facts
- `fk debrief` - the same as fk aar: what did you do, in a short checked report
- `fk order` - job order for a side session: situation filled in, limits and reporting fixed, you write mission and tasks
- `fk report` - the same as fk sitrep: a short checked status report
- `fk sitrep` - the status report, filled in from facts and checked (fk sitrep --lang ro; fk sitrep check FILE checks one)
- `fk status` - how far we are: where we started, % done, jobs, problems, what waits for you

**size**

- `fk find` - find files, or lines in a file
- `fk recycle` - same as rm: move files to the Recycle Bin / trash
- `fk rm` - trash files; delete a worktree that is on GitHub
- `fk space` - where did the disk space go: a screen with the arrow keys (biggest folders and files, find, recycle with a check first)

**software**

- `fk has` - is this program installed here? one line: where, which version, which probe found it (fk has git)
- `fk programs` - Find installed programs and write local tool cards (old name kept)
- `fk sw` - what programs are installed here: fk sw find NAME, fk sw list, fk sw audit

**sync**

- `fk sync` - is this computer in step with GitHub?
- `fk update` - update Fieldkit on this computer, git checkout or release folder, to the newest checked version; fk undo takes it back

**task**

- `fk agent-adapters` - which coding agents this computer can start and stop
- `fk hard` - start ONE hard job on the stronger model (Opus-class worker): fk hard BRIEF.md; every other job stays cheap
- `fk peer-jobs` - list the jobs running on the other computer
- `fk stop-job` - stop one job by its id (add --on PEER for the other computer)
- `fk truth` - of the jobs that said done, how many reached main? (merged, open, closed, no PR)

**tester-path**

- `fk tester-path` - before a tester gets a command: run it from an empty home folder and refuse it if it leaves a reader wondering (fk tester-path 'next' 'sitrep')

**theme**

- `fk colores` - elige los colores de la pantalla, faciles de leer (arriba/abajo, Enter guarda, Esc mantiene)
- `fk culori` - alege culorile ecranului, usor de citit (sus/jos, Enter salveaza, Esc pastreaza)
- `fk tema` - alege culorile ecranului, usor de citit (sus/jos, Enter salveaza, Esc pastreaza)
- `fk tema-es` - elige los colores de la pantalla, faciles de leer (arriba/abajo, Enter guarda, Esc mantiene)
- `fk teme` - alege culorile ecranului, usor de citit (sus/jos, Enter salveaza, Esc pastreaza)
- `fk theme` - pick readable screen colours (Up/Down, Enter saves, Esc keeps); fk theme list | audit | ID

**thermal**

- `fk heat` - GO or WAIT: is the computer cool enough to start a job?
- `fk sensors` - every hardware sensor on one screen: CPU, fan, zones, battery, disks (Windows)

**tidy**

- `fk tidy-plan` - shows what a cleanup would do, changes nothing (old name kept)
- `fk tidy-prove` - proves whether local changes are already published (old name kept)
- `fk tidy-run` - cleans up projects, every step with a way back (old name kept)
- `fk tidy-status` - old and forgotten work across local and GitHub, read-only (old name kept)
- `fk tidy-verify` - checks local copies match GitHub (old name kept)

**timers**

- `fk timers` - show every place that could stop something on a timer, and why it is safe (slow is not stuck)

**tinymodel**

- `fk tiny.data` - training pairs for a small local model, from your finished jobs, private data held back: fk tiny.data

**tools**

- `fk tools` - every tool Fieldkit knows
- `fk tools.measure` - how many tool cards are left to merge, and the list size in tokens

**tree**

- `fk kernel` - the kernel harness as a tree: where it stands and its cookbook, step by step
- `fk tree` - every harness as a tree: what GitHub, sessions, icons, screens, Firefox, kernel and OpenCode tools can do, with their cookbooks

**undo**

- `fk anuleaza` - undo, under its Romanian name: take back what I just did
- `fk undo` - undo something I just did: the last 10 actions, type a number

**update**

- `fk updates` - what on this machine is behind what was published

**voice**

- `fk mute` - keep one session silent: a word from its title
- `fk quiet` - stop the voice alerts
- `fk speak` - turn the voice alerts on (they speak only when there is something new for you)
- `fk unmute` - let that session speak again
- `fk voice` - voice alerts: on or off, what is muted, why the last ones were silent

**web**

- `fk web` - search the internet or read a page with Gorilla Web (direct, no browser opened)
- `fk web-search` - search the internet with Gorilla Web (DuckDuckGo and others), no browser opened

**who**

- `fk asked-admin` - which program asked Windows for administrator rights, who started it, and with which command line
- `fk busy` - what is using the processor and the disk right now, and whose it is
- `fk crashed` - why a program crashed: crash records and local dumps
- `fk locks` - which programs hold this file or folder open
- `fk memory` - where the memory went: RAM, the biggest programs, local models loaded
- `fk startup` - everything that starts with this computer, and what is new since you last looked
- `fk storm` - who started the most programs in the last minutes, and which question was asked again and again
- `fk talkers` - which programs talk on the network, and who listens on which port

**win-kb**

- `fk msdocs` - search Microsoft's own Windows documentation offline: passages and the address to cite
- `fk msdocs-get` - install the Microsoft Windows documentation index (download, or --from-source, or --local PATH)
- `fk msdocs-pack` - make the release pack of the Microsoft documentation index (what the emerge recipe win-kb runs)
- `fk msdocs-sources` - which Microsoft documentation repos are in the pack and which are left out, and why
- `fk msdocs-status` - is the Microsoft documentation index installed, how many articles, from which sources

**win11**

- `fk explorer-dump` - save the proof when Windows Explorer next crashes
- `fk win11-app-debloat-check` - win11-app-debloat --check: what is on now, read-only (old name kept)
- `fk win11-copilot-check` - win11-copilot --check: what is on now, read-only (old name kept)
- `fk win11-explorer-separate-check` - win11-explorer-separate --check: what is on now, read-only (old name kept)
- `fk win11-onedrive-check` - win11-onedrive --check: what is on now, read-only (old name kept)
- `fk win11-recommendations-check` - win11-recommendations --check: what is on now, read-only (old name kept)
- `fk win11-services-check` - win11-services --check: what is on now, read-only (old name kept)
- `fk win11-text-input-guard-check` - win11-text-input-guard --check: what is on now, read-only (old name kept)
- `fk win11-update-deferral-check` - win11-update-deferral --check: what is on now, read-only (old name kept)
- `fk win11-update-distribution-check` - win11-update-distribution --check: what is on now, read-only (old name kept)
- `fk win11-visual-effects-check` - win11-visual-effects --check: what is on now, read-only (old name kept)
- `fk win11-xbox-services-check` - win11-xbox-services --check: what is on now, read-only (old name kept)

**winadmin**

- `fk wa` - the Windows admin menu: type a number, it runs that one command (fk wa list for the list)

**wintweak**

- `fk update-no-restart` - Stop Windows Update restarting this computer by itself; updates still install (needs administrator; --undo puts it back)
- `fk update-no-restart-check` - Is the no-automatic-restart policy in place? Read-only
- `fk win11` - The Windows 11 tweaks framework: modules, fit, OEM check, run a module (old name kept)
- `fk win11-app-debloat` - Remove preinstalled Windows apps by tier (old name kept)
- `fk win11-copilot` - Turn Copilot off on Windows 11 (old name kept)
- `fk win11-explorer-dump` - Save the proof when Windows Explorer next crashes (old name kept)
- `fk win11-explorer-separate` - Open folder windows in their own process (old name kept)
- `fk win11-fit` - Check which Windows 11 tweaks fit this PC (old name kept)
- `fk win11-modules` - The Windows 11 tweaks modules completeness check (old name kept)
- `fk win11-oem` - Check OEM apps and drivers before tweaking Windows 11 (old name kept)
- `fk win11-onedrive` - Block OneDrive on this machine (old name kept)
- `fk win11-recommendations` - Turn off Start menu recommendations and tips (old name kept)
- `fk win11-services` - Disable background services by profile (old name kept)
- `fk win11-text-input-guard` - Install guard that ends a stuck TextInputHost (old name kept)
- `fk win11-update-deferral` - Hold Windows feature updates for 3, 6 or 12 months (old name kept)
- `fk win11-update-distribution` - Stop Windows Update Delivery Optimization peering (old name kept)
- `fk win11-visual-effects` - Turn off Windows visual animations (old name kept)
- `fk win11-xbox-services` - Disable Xbox background services (old name kept)

**zero**

- `fk zero.off` - turn the coordinator (Zero) off: no check-in and no Zero hints; guards and fk inbox still work
- `fk zero.on` - turn on one coordinator session (Zero) that watches your other sessions

---

# For developers: how it works, and how to check it

Written for someone who will audit, fork or change the code. It covers the same release as the plain-language part above; neither is a summary of the other.

<!-- developer track: in full, on this page -->

### Summary

One day of unattended plan work on the 0.12.4 tree (2026-12-29) exposed throughput faults in the merge train (`fieldkit/method/batch.py`) and the keeper's slot fill (`fieldkit/lifecycle/slotfill.py`, `keeper.py`). Each was repaired with a test and a proof list. Measured on that day before the repairs: 43 bundles carrying 192 changes by 14:43 (mean 4.5 per bundle, median 17 minutes between merges); 57 changes in 9 bundles between 15:20 and 18:20. The limit was the supply of green changes per trip, not the door size. No user-facing command was removed. Published inside the 24-hour window on the owner's order (inbox 777).

### Known alternatives considered

Not available in the source material, except: a rebuild of the prepared bundle at every look already existed (G19.498); `_join_late` adds the remaining late changes at open time and leaves the prepared head as tested when the push fails.

### Architecture impact

`batch.prepared_for` now takes `pol` and `push` and may return a head newer than the prepared one; callers must not assume the prepared head. `batch.journal` of a merge calls `keeper.merge_done`, so a merge is an event for the slot fill, not something found at the next beat. A row record gains `blocked_open`; `slotfill.released` / `_release_over` are read on every pass. `fieldkit/method/mistakes.yaml` is merged entry by entry by `fieldkit merge-driver`.

### Toolchain

```
Python 3.11+; build and release only through `fieldkit emerge run fieldkit --mode release --var tag=v0.12.5`; tests in GitHub CI on ubuntu-latest and windows-latest, sharded.
```

### Resource deltas

Tool hook, allowed call: 29 Fieldkit modules loaded again, not 34 (G19.566). Job places used on the reference laptop: 31 % on the last counted day, 66 % over two hours on 2026-12-29 20:45; target 80 %, NOT reached. Installer size: N/A (not measured for this version).

### Code changes

| File | Change | Old Behavior | New Behavior |
|------|--------|--------------|--------------|
| `fieldkit/method/batch.py` | modified | A prepared batch opened with the members it was built with. | `_join_late` joins the green changes it never tried, up to the size limit; a conflicting one is left out and journaled; `status` prints left-out counts per file (`left_per_file`). |
| `fieldkit/method/batch.py` | modified | A red batch's culprit search held every green labelled change. | Green changes outside the red batch are bundled at the same level (`_apart`, `_rest_groups`); a batch in tests ends when main fails the same check. |
| `fieldkit/method/batch.py` | modified | A plan-text batch could be called green on a red required check. | Never green while a check GitHub requires is red (G19.547). |
| `fieldkit/lifecycle/slotfill.py` | modified | A blocked row was looked at again once a day. | A published release or a closed request frees it; the reason is read every pass; a freed row starts at once (G19.553). |
| `fieldkit/lifecycle/slotfill.py` | modified | An approved owner item left its row parked; one parked row held its group. | The approval opens the row; the group goes on without the parked row (G19.548). |
| `fieldkit/lifecycle/keeper.py` | modified | The loop rest also applied with a free place; a merge was seen at the next beat. | Job end and merge ask the scheduler at once (`merge_done`); the rest numbers are unchanged (G19.556). |
| `.github/workflows/*.yml (seven files)` | modified | A failed shard left only GitHub's log, unreadable without sign-in. | Each test job saves its output file, also after a failure (`shard-log-*` artifacts). |
| `fieldkit/autopilot/answerfirst.py, toolrouter.py` | modified | The answer-first mark imported hardlines on every call. | It reads the state folder from the loaded module or the environment; no extra import on an allowed call (G19.566). |
| `fieldkit/method/mistakes.yaml, projects/fieldkit/cookbook.yaml` | modified | - | New records and procedures for each fault of the day, among them `finished-changes-seem-to-wait-at-the-merge-door` and step A2 of `an-approved-job-does-not-start`. |

### Subsystem changes

**OTHER:** Merge train: late joins, red bisect apart from green, per-file left-out count.

**OTHER:** Keeper slot fill: event-driven fill on job end and merge; release and closed-request readers; kept run logs for a blocked job that names a run (G19.555).

**OTHER:** Release stage: the telemetry scan reads the git tree, not nested worktrees (G19.543).

**TUI:** Roadmap: PARTLY with steps done of all steps.

### Test coverage

- **Added:** tests/test_g19_569_late_green_joins.py, tests/test_batch_prepared.py rows, tests/test_row_rechecked_before_start.py, proof lists tests/g19_569_late_green_mutations.yaml and others named in the rows.
- **Removed:** None stated.
- **Notes:** A new don't rule must name a proof file that exists (`new-rule-proof` gate). One timing test of the whole hook process flaked at 121 ms against 100 ms and held the train for 37 minutes; the bar was not raised, the hook was made lighter (G19.566).

### Security posture

No new network endpoint in the installed program. CI only: the pack step in tests.yml holds `GH_TOKEN` for `.github/e2e/auditbin_fetch.py` (owner item 751); `relupdate.latest` still reads GitHub without a token. Workflow changes are limited to the kept-output step (owner items 759, 761). No CVE addressed.

### Deployment

**Prerequisites:**
- An installed Fieldkit 0.12.x, or a clean Windows 10/11, Debian-family or Intel macOS 10.13+ machine

```bash
# fetch
fk update
# Expected: the last line names version 0.12.5
# verify
fieldkit installed check
# Expected: PASS, HEAD = the tag's commit
# verify_active
fieldkit ship batch status
# Expected: the last bundles; a line 'left out today' when a change was left out
# rollback
fk undo
# Expected: the previous version is active again
```

**Rollback:**
  1. Undo the update
     `fk undo`

### Known issues

**[medium]** SLOTS IDLE with 'all tries used' (deferred to next version)
- Cause: `AGAIN_AFTER_TRIES_S = 86400` in slotfill.py: a row past MAX_TRIES is tried again once a day.
- Remedy: `fieldkit queue retry ROW --why WORDS`

**[medium]** Only one batch pull request is in tests (deferred to next version)
- Cause: The train tests one batch at a time.
- Remedy: None; the draft-second-batch change is open, not merged.

**[low]** A row stays 'blocked for the owner' after the approval (deferred to next version)
- Cause: The worker's free-text reason names no inbox item number.
- Remedy: `fieldkit inbox list`, then `fieldkit queue retry ROW --why WORDS` (cookbook step A2).

### Claim sources

| Claim | Basis | Evidence |
|-------|-------|----------|
| 43 bundles, 192 changes, mean 4.5, median 17 minutes by 14:43; 57 changes in 9 bundles 15:20 to 18:20 | 📄 stated in input | state/ship batch journal, read by Zero 2026-12-29 14:43 and 18:20 |
| 29 modules, not 34, on an allowed hook call | 📄 stated in input | commit 'An allowed call of the tool hook loads 29 Fieldkit modules again, not 34 (G19.566 steps 1-2)' |
| Job places 31 % last counted day, 66 % over two hours | 📄 stated in input | `fieldkit keeper status`, 2026-12-29 20:45 |
| Hook timing flake 121 ms against 100 ms, main red 15:37 to 16:14 | 📄 stated in input | tests/test_zero_command.py; G19.566 |


---
**How to verify this document:**
`📄 stated in input` — the model's phrasing of something your source text said.
Find the matching line in the original to verify.
`🤖 model inference` — the model's own judgment or synthesis. Treat as opinion,
not measurement. Re-run on the same input and check whether specific numbers
stay consistent between runs.

*Auto-generated DITA-structured technical release notes.*
