---
title: rghcard
date: 2026-12-04 22:52:28 +00:00
tags:
  - sedzinfo
  - GitHub Actions
draft: false
repo: https://github.com/sedzinfo/rghcard
marketplace: https://github.com/marketplace/actions/rghcard
version: v0.4.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  The rghcard action generates beautiful, responsive GitHub statistics cards that stay sharp on any screen. It automates the process of displaying contributions, statistics, activity, and visitors in a visually appealing format, including charts and visualizations. The cards dynamically adjust to the user's preferred color scheme and can be refreshed weekly by the repository owner.
---


Version updated for **https://github.com/sedzinfo/rghcard** to version **v0.4.0**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rghcard) to find the latest changes.

## Action Summary

The rghcard action generates beautiful, responsive GitHub statistics cards that stay sharp on any screen. It automates the process of displaying contributions, statistics, activity, and visitors in a visually appealing format, including charts and visualizations. The cards dynamically adjust to the user's preferred color scheme and can be refreshed weekly by the repository owner.

## What's Changed

* Four new cards, so that each card stays uncluttered:
  * `activity_card()`: the pull requests, issues, reviews and new repositories of the user, their
    followers, their contributions by type as a ring, their contributions by day of the week,
    and the repositories they commit to most.
  * `visitors_card()`: the unique visitors and cloners of the repositories in the last 14 days,
    the sites that sent them and the pages they viewed.
  * `actions_card()`: the GitHub Actions runs, the share that succeeded, those that failed, the
    time they took, the busiest workflows and the repositories whose runs take longest.
  * `code_card()`: the bytes of code in each language as a ring, the stars at the end of each
    month, the largest repositories, and the forks and watchers.

  Any card can show the charts of any other: `panels` chooses from all of them. The article
  [More cards](https://sedzinfo.github.io/rghcard/articles/more-cards.html) explains them.
* The rghcard action draws the six cards, as SVG files: sharp on any screen, and a tenth of the
  size of a PNG, which counts in a profile repository that keeps every version of its cards. Its
  new inputs are `cards`, which chooses the cards, `format`, `svg`, `png` or both, and the charts
  of the new cards, `activity-panels`, `visitors-panels`, `actions-panels` and `code-panels`.
  `days` also sets the days of the GitHub Actions card.
* A profile that shows the PNG cards of rghcard 0.3.0 shows cards that are no longer updated, and
  the run warns of them: change `.png` to `.svg` in its README and delete the PNG cards, or keep
  PNG cards with `format: png`.
* `collect_stats()` collects more, in new tables of the history: `traffic` (GitHub's totals of
  its 14 days, with the unique visitors and cloners), `referrers` and `pages` (the ten top
  referring sites and the ten most viewed pages of each repository), `languages` (the bytes of
  code of each repository in each language), `stars` (the time of each star, not who gave it),
  `profile` (the followers, and the users followed) and `contribution_types` (the contributions
  of each year by type). `repos` has the watchers of each repository, and `actions` the start
  and the end of each run. A history of rghcard 0.3.0 still draws every card: the new tables
  start with the next collection, and the runs collected before have no times.
* `use_rghcard_action()` has the arguments `cards` and `format`, and prints the README code of the
  cards it draws.
* A ring whose legend has long names, such as "Jupyter Notebook", is a little smaller and thinner,
  so that the names fit, with the same room for the total in the middle.


