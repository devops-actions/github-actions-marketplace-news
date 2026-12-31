---
title: PokéParty Profile Roster
date: 2026-12-31 10:58:07 +00:00
tags:
  - brufino
  - GitHub Actions
draft: false
repo: https://github.com/brufino/pokeparty
marketplace: https://github.com/marketplace/actions/pokeparty-profile-roster
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **pokeparty** automates the process of tracking and visualizing Pokémon collected from GitHub contributions. It creates a detailed PC Box document and an animated SVG showing each caught Pokémon, with features to automatically choose a strong active party. The action is configurable to select common starters or hand-pick favorites from the collection.
---


Version updated for **https://github.com/brufino/pokeparty** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pokeparty-profile-roster) to find the latest changes.

## Action Summary

**pokeparty** automates the process of tracking and visualizing Pokémon collected from GitHub contributions. It creates a detailed PC Box document and an animated SVG showing each caught Pokémon, with features to automatically choose a strong active party. The action is configurable to select common starters or hand-pick favorites from the collection.

## What's Changed

Initial public release of **PokéParty** — turn your GitHub contributions into an animated 6-Pokémon party.

### Highlights
- **Complete Gen 1 & Gen 2 Pokédex (`#001`–`#251`):** All 251 Pokémon across 129 evolution families (including all 5 branched families: Eevee, Oddish, Poliwag, Slowpoke, and Tyrogue). See [POKEDEX.md](POKEDEX.md).
- **Collect → Evolve → Choose Your Best 6:** Deterministic per-username catching (1 starter at `1+` commit, +1 new Pokémon every `25` contributions, uncapped) with rarity tiers (`Uncommon 250+`, `Pseudo-Legendary 600+`, `Legendary 1,600+`, `Mythic 2,500+`) and automatic Best-6 selection (plus optional `starter` and `party` overrides).
- **Self-contained animated SVG & clickable PC Box:** Generates an automatic Light/Dark mode `assets/party.svg` with embedded Gen V pixel GIF sprites alongside a visual sprite-illustrated `PC_BOX.md`.
- **Zero external dependencies:** Pure Python 3.11+ standard library.
