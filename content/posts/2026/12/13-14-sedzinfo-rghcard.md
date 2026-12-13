---
title: rghcard
date: 2026-12-13 14:55:57 +00:00
tags:
  - sedzinfo
  - GitHub Actions
draft: false
repo: https://github.com/sedzinfo/rghcard
marketplace: https://github.com/marketplace/actions/rghcard
version: v0.5.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  rghcard is a GitHub Action that generates interactive statistics cards to visualize and track various aspects of your GitHub account. It automates the creation of contributions, statistics, activity, visitors, and GitHub Actions runs reports as SVG files, providing a clear and customizable overview of your GitHub profile. The action refreshes these cards weekly and retains page views and clones for 14 days, offering insights into your repository activity and user engagement.
---


Version updated for **https://github.com/sedzinfo/rghcard** to version **v0.5.0**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rghcard) to find the latest changes.

## Action Summary

rghcard is a GitHub Action that generates interactive statistics cards to visualize and track various aspects of your GitHub account. It automates the creation of contributions, statistics, activity, visitors, and GitHub Actions runs reports as SVG files, providing a clear and customizable overview of your GitHub profile. The action refreshes these cards weekly and retains page views and clones for 14 days, offering insights into your repository activity and user engagement.

## What's Changed

* The functions are named with a verb first, as `collect_stats()` is. The card functions are now
  `plot_contributions_card()`, `plot_stats_card()`, `plot_activity_card()`,
  `plot_visitors_card()`, `plot_actions_card()` and `plot_code_card()`, and `example_stats()` is
  `get_example_stats()`. The old names are gone, so R code that calls them needs the new ones.
  Workflows that use the GitHub Action need no change.
* The code card shows the stars again. GitHub now gives the time of each star only to the owners
  of a repository, and not to every token of theirs: with the fine-grained token of the rghcard
  workflow, and for another user, the chart of the stars at the end of each month said "Nothing in
  these months", and the key figures left out the stars of the last 12 months. `collect_stats()`
  now reads GitHub's history of the stars of each day, which it gives to any token, or none.

  The table `stars` has a row for each repository and day with stars, with `date` and `count`, in
  place of a row for each star with its time in `starred`, and the stars of an older history are
  counted per day as it is read. When GitHub does not give the history of the stars,
  `collect_stats()` warns, and keeps those of the collection before.
* `view_card()` shows a card in the Viewer pane of RStudio or Positron, as a web page that tells
  the value of each column and bar when you point at it, or in the Plots pane, as a picture drawn
  again to the size of the pane when it is resized. It takes what the card functions return: the
  file of a card, SVG or PNG, or its SVG code. The examples of the card functions show their
  cards with it in the Plots pane, and those of `collect_stats()` show all six, so the help pages
  on the website show them too. Only the examples that save files are not run.
* A new help page, `?rghcard_stats`, describes the statistics that `collect_stats()`,
  `read_stats()` and `get_example_stats()` return, a list of 14 data frames: what one row of each
  table is, and the type and meaning of each column, with what grows and what is replaced at each
  collection. Printing the statistics points to it, and counts a table of one row as "1 row".
* A new function, `generate_card_snippet()`, returns the README code that shows the cards, which
  `use_rghcard_action()` prints, for the cards, themes and formats you choose. By default it shows
  all six cards, in both themes, as SVG.
* The articles are three, written anew:
  * [Get started](https://sedzinfo.github.io/rghcard/articles/rghcard.html) sets the cards up on
    your GitHub profile, step by step on the GitHub website, with no R on your computer.
  * [Plot the cards in R](https://sedzinfo.github.io/rghcard/articles/plot-cards.html) collects
    the statistics of your account into CSV files and plots the six cards from them, as SVG or PNG
    files, with all 23 charts to choose from.
  * [Explore the data](https://sedzinfo.github.io/rghcard/articles/explore-data.html) goes
    through the 14 tables behind the cards with base R, with charts of what the cards leave out.

  The articles on each card are gone: the help page of each card function explains its numbers
  and charts, and the addresses of the old articles lead to the new pages.
* The help pages show their links, code and lists, where they showed the Markdown they are
  written in, such as `[collect_stats()]` and backticks.
* When GitHub refuses a token, `collect_stats()` gives the pages of both kinds of token,
  fine-grained and classic, and `gitcreds::gitcreds_set()` for the git credential store.
* The documentation was checked against the package: the README asks for R 4.1 or newer, which gh
  needs, and the description of the action names all six cards.
* The axis of a column chart counts in whole numbers: up to 2, it had lines at the halves, which
  it labeled 0, 1, 1, 1, 2, as on the stars of a code card with 2 stars.


