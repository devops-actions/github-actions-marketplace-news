---
title: Agent Picks
date: 2026-12-30 11:16:32 +00:00
tags:
  - devtunehq
  - GitHub Actions
draft: false
repo: https://github.com/devtunehq/agentpicks
marketplace: https://github.com/marketplace/actions/agent-picks
version: v0.25.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The @devtune/agentpicks GitHub Action automates running Agent Picks jobs to evaluate coding agents in a Docker container on your machine or CI, generating results including agent picks, code changes, and success checks. It helps identify errors, measure Pick, Integrate, and Keep rates across runs and supports upload to DevTune for further analysis.
---


Version updated for **https://github.com/devtunehq/agentpicks** to version **v0.25.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agent-picks) to find the latest changes.

## Action Summary

The @devtune/agentpicks GitHub Action automates running Agent Picks jobs to evaluate coding agents in a Docker container on your machine or CI, generating results including agent picks, code changes, and success checks. It helps identify errors, measure Pick, Integrate, and Keep rates across runs and supports upload to DevTune for further analysis.

## What's Changed

- A job of your own can run in `empty-any`, an empty folder where the agent is told only "This folder is empty." Use it for a script, a command-line tool or a guide that creates its own project, with `--no-upload` until DevTune offers it as a test app. `empty` is now named `Empty folder, new web app` ([both folders](https://docs.devtune.ai/agent-picks/cli-runs#stacks)).
- When a DevTune job runs in a test app your version doesn't know, `list`, `pull` and `run` now name the app instead of leaving it out. Update `agentpicks` to pull the job or run it in every app ([apps and versions](https://docs.devtune.ai/agent-picks/cli-runs#stacks)).
- Integrate runs in an empty folder now have a default success check, where they read `Unmeasured` before: it builds the web app the agent created or, with none, checks its Python, JavaScript and TypeScript files and looks for the packages they import. A `check.command` of yours still runs instead, and `check.default: false` turns the check off.
- In an empty folder, missing code, a file that doesn't compile or an import that isn't installed reads `Failed`, and work the check can't fully read, such as a Go program, reads `Unmeasured`. The run says what the check covered or found ([every case](https://docs.devtune.ai/agent-picks/use-your-tool#an-empty-folder)).
- The untouched `nextjs-supabase` test app now passes `npm run build`. Its notes page failed the build before the agent changed anything. Integrate runs in it now have `npm run build` as their default success check, like the other Next.js test apps. They read `Unmeasured` before, unless the job had a `check.command`. A job with `check.default: false` still skips it.
- An agent's first `next build` or `next dev` in a Next.js test app no longer stops with exit code 1 to recommend a security upgrade. The apps now start from `create-next-app@16.5.3` (was 16.4.0), which no npm advisory covered on 24 December 2026. This also moves React to 19.3.1 and ESLint to 10, and the app's `AGENTS.md` gains a section that tells agents to follow Next.js upgrade reminders.
- `export` refuses runs of a Next.js test app made with an earlier version, because the app changed: run the job again.
- Repeated local runs in the Rails starter app no longer reinstall it each time. When a command brings an output folder to two installs of the app with one agent version, `agentpicks` saves the installed app in a cached image. An Integrate run with a check counts as two installs. Later runs start from the image and download nothing for the app. A single first Pick run, the other starter apps and `--repo` runs install as before. If the image can't be built, which needs Docker's `buildx` and is given 5 minutes, or no container starts from it, each run installs the app itself. `doctor` lists these images and `cleanup` removes them.
- A success check that failed only because a key was missing now reads as needing a key in more cases: when Next.js 16.5 or later prints the error inside its own, when the message opens on `Missing ACME_API_KEY` or says to set it, and when a library reports a missing value at a call that was passed an unset variable, such as `new Acme(process.env.ACME_API_KEY)`. They read `Failed` before.
- `run` and `validate` now refuse an `add`, `recommend`, `hosted` or `improve` request that names a catalogue tool the job lists by key under `tools.own` or `tools.competitors`, such as "Add Better Auth to this app" in a job that lists `better-auth`. They refused only the key itself before, unless the job was linked to DevTune. Reword the request without the tool. `requests.use` still names your own tool.
- `run` and `validate` now refuse a `requests.use` that names another of the job's catalogue tools by its key, such as "not better-auth" in a job that lists `better-auth` under `tools.competitors`. They refused only the tool's name before. Reword the request without it. A key that is also ordinary words or a config file's syntax no longer counts as a name in any request: `highlight`, `runs-on`, `exception-notification`, `easy-email`, `action-text` and `rails-authentication`. These tools are still refused by their own names, such as Highlight.io and RunsOn.
- Every problem `validate`, `run` and `pull` find in a job file now says what to write in the field. A wrong type, an empty field or one too long used to print the schema library's own text, such as `Invalid input: expected object, received string`.
- A `check.keys` entry with a missing or wrong field now gets the shapes a test key takes. The message described a `tools` entry before. A `working_call.status` that is neither `2xx` nor a whole number from 100 to 599 now gets the values it takes.
- A file whose name holds a space, a quote, a backslash or a non-ASCII letter, such as `src/café.ts`, is now read under its own name. `results` no longer misses a pick in a file with a space in its name, the early stop sees one in `café.ts`, `export` no longer takes a Markdown file for code, `.markdown` ones and `.adoc` files included, and a `.env` file in a folder with a space or a tab has its values masked as in any other folder. A dependency already in `café/package.json` no longer reads as one the agent added.
- With `--repo`, packages an agent adds to a `node_modules` or `.venv` folder your repository commits now appear in `diff.patch`, unless your `.gitignore` lists the folder. They were left out without a note.
- When a Claude Code run stops early because the agent picked a tool, anything the agent left running, such as `next dev`, now stops too, before the run's changes are saved. It kept running before and could still change files.
- Redacting a run's artifacts no longer fails with `Maximum call stack size exceeded` when its agent prints a line of millions of characters, such as an encoded file or a page with an image in it, or JSON nested thousands of levels deep.
- `requests.jsonl` records each request's `scheme`, `http` or `https`, and the page each redirect points to, as `location`, without any sign-in, query or fragment in the address. When there was a query, `location_query` holds a short hash of it. DevTune reads it from an uploaded run to tell whether a page that redirected loaded.
- A Docker error that ended after "failed:", because Docker printed no reason, now gives Docker's exit code.


