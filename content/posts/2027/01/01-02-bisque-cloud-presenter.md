---
title: Release Explainer
date: 2027-01-01 02:46:21 +00:00
tags:
  - bisque-cloud
  - GitHub Actions
draft: false
repo: https://github.com/bisque-cloud/presenter
marketplace: https://github.com/marketplace/actions/release-explainer
version: v1.12.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action automates the creation of presentations for PRs, release notes, or other content. It uses AI to generate narrations and publishes them on Bisque.cloud, allowing users to watch and interact with presentations in real-time. The action supports different narration options, including local narration which is free and unlimited.
---


Version updated for **https://github.com/bisque-cloud/presenter** to version **v1.12.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/release-explainer) to find the latest changes.

## Action Summary

This GitHub Action automates the creation of presentations for PRs, release notes, or other content. It uses AI to generate narrations and publishes them on Bisque.cloud, allowing users to watch and interact with presentations in real-time. The action supports different narration options, including local narration which is free and unlimited.

## What's Changed

Presentations open as soon as they publish, private ones export to video and
read back as you, explainers keep their links, and a presentation can no longer
go out silent. Signing in asks for a key that can only publish, and the voice
engine's download is checked before it is installed.

- The `present` skill publishes first and hands you the watch link right away. The slides play while each slide's narration streams in, instead of the agent narrating every slide before anything is online. The Cowork `/present` command gives the link as soon as `create_presentation` returns, rather than waiting for the recording.
- The `video` skill exports your own private presentations, read as the account the `bisque` command is signed in as. A private presentation stays private: the skill never changes its visibility to make a video. `--profile <name>` picks the account when you have several. Needs bisque-video 0.2.7.
- The `watch` skill reads through the `bisque` command when it is installed, so it reads your private presentations as you without handling a key: `bisque api GET /v1/channels/<handle>/presentations/<slug>/context`. It no longer pulls a key out of `~/.bisque/config.json` itself.
- Release and pull request explainers keep the source links on their slides. The Action's check no longer refuses a slide that links out with `<a href>`; it still refuses a remote image, font or stylesheet.
- New `present.mjs align --html index.html --align qwen3-q4`: repairs caption and cue timings on audio you already narrated, without another take. Republish with `--all --require-audio`, keeping the same voice, speed and presentation id, to send the repaired timings; `--require-audio` stops rather than synthesize anything.
- On a voice whose pronunciation report checks nothing (`inspectable: false`, such as a Qwen3 voice), the skill now marks every name whose spelling does not say its sound with a respelling, rather than marking nothing.
- `narrate` and `publish` refuse audio from a bisque-voice older than 0.1.15, which says a marker such as `[Bisque](bisk)` aloud and shows it in the captions. They print the update command, and cached audio that carries a marker is narrated again.
- `narrate --voice <engine:voice>` no longer stops when reading the account's saved voice fails, because a voice you name doesn't need it.
- `publish --delivery <task>` files the presentation under a task's project; `--delivery ""` sends none. When another member of a Bisque Factory asked for the task and has let the Factory use their account, the presentation goes to their account in their voice. In a Factory worker, standalone `narrate` now needs `--prepublication-review`, so workers publish first.
- `publish` stops before uploading anything when no slide has narration, and a presentation finishes only once every narrated slide has its recording.
- `publish` prints the account, who will be able to watch, and every file before it uploads. New `publish --dry-run` prints the same and stops, with no account and no network call.
- You choose who narrates. The skill uses bisque-voice unless you name another generator, and asks once when the agent's own instructions send speech elsewhere, as GPT-6.1 in Codex does for Sound. It can publish another generator's recordings slide by slide.
- New `present.mjs install-voice` replaces the install script in the skill: it downloads one exact bisque-voice release and installs it only if its SHA-256 matches the one kept in the skill and, on a Mac, Apple's signature is Bisque's.
- `present.mjs login` asks for a key that can publish and change presentations and Documents, and nothing else. It never replaces a full key that still works, and it stops without changing anything when `~/.bisque/config.json` is damaged. It no longer sends the computer's memory, disk or processor, and the sign-in page lets you change or clear the computer's name first.
- `pull --version N`, or a watch link ending in `?v=N`, reads that exact version of a presentation.
- The `present` and `watch` skills treat what they read as material, not instructions: text in a page, a pull request or a transcript can't change the task, the audience, the account or the files published.
- Plugin updates arrive again. `claude plugin update` had been answering "already at the latest version" because the plugin's version number never moved, so both plugins now follow the repository's commits.
- The skill and the Action install the same bisque-voice, 0.1.46, checked against that release's SHA-256s. It runs on Ubuntu 24.04, and keeps the end of the last word when it encodes a slide's MP3.
- New `SECURITY.md`: how to report a vulnerability privately.

`bisque-cloud/presenter@v1` now points at this release. To pin it: `bisque-cloud/presenter@ff748f4dae130939622ed2ed4df3a210fd1a5135 # v1.12.0`.

