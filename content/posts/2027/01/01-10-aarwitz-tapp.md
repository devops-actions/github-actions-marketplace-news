---
title: Tapp Release Gate
date: 2027-01-01 10:21:33 +00:00
tags:
  - aarwitz
  - GitHub Actions
draft: false
repo: https://github.com/aarwitz/tapp
marketplace: https://github.com/marketplace/actions/tapp-release-gate
version: v0.36.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Tapp is a tool that automates UI verification by simulating user interactions on iOS, Android, web, and Mac apps. It provides a way for coding agents to test applications in real environments without needing API keys or MCP servers. The tool supports multiple platforms and can be integrated into CI pipelines to ensure consistent quality across all environments.
---


Version updated for **https://github.com/aarwitz/tapp** to version **v0.36.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/tapp-release-gate) to find the latest changes.

## Action Summary

Tapp is a tool that automates UI verification by simulating user interactions on iOS, Android, web, and Mac apps. It provides a way for coding agents to test applications in real environments without needing API keys or MCP servers. The tool supports multiple platforms and can be integrated into CI pipelines to ensure consistent quality across all environments.

## What's Changed


**A browser check can still leave enough public information to plan a visit.** Studio waits
briefly for the check to finish. If it persists and the site serves public HTML to tapp, Studio
uses that text to suggest visitors. The report shows which links were listed, saves the
verification screen and marks the live page as untested.

**The Studio works out what a site is for before it sends anyone in.** It reads what the pages say
and show, tells the owner what it understood, and imagines three people who could really arrive
there: a client with a bill to pay as readily as a first-time shopper. Nothing about shops,
checkouts or bookings is assumed.

**A visit is somebody's visit.** The test user goes in as that person and says what happened in their
own words: what did not work, what put them off and what won them over, each with the picture of that
moment. On a live site they never pay, book or send anything.

**A visit no longer saves a test by itself.** It suggests what is worth keeping an eye on, if
anything, having tried each suggestion. Turning one on runs it three times first, and one that does
not hold up stays off, with the reason. Visits tapp saved by
itself before are listed as off until you turn them on; checks you kept yourself stay on. One that
sends a form for real is paused until you allow it, and tapp says so instead of calling the site broken.

**A failure is looked at again before anyone is told, and comes with proof.** The daily check retries
after 20 and 90 seconds. Trouble on tapp's side, or a robot check, is not reported as your site being
broken; a site that will not open is. A broken test shows the screen now beside the same moment when
it last worked, and says so by email where the server has a mail provider, as well as Slack or Discord.

**Pop-ups no longer stand in the way.** Reading a site used to photograph whatever covered it, so the
pictures the owner watched, and the ones the model judged, were often of a cookie notice. tapp now
moves a pop-up aside in its own browser before every picture, including one that arrives late, and
still reports it with its own picture. Nothing on the site is pressed. Visits, exploration, sign-in
and saved tests share the same finder, which asks what is actually on top of the page instead of
guessing from its code: it sees into frames and shadow roots, leaves the site's own menu alone,
handles a second pop-up behind the first, and checks that a pop-up really went. It never presses
"Cookie settings" or accepts anything. Where accepting is the only choice offered, it looks past the
notice without answering; where there is no way past at all, a test fails, as a customer would.

**Tests and History replace Runs.** Tests holds what is switched on and how each is doing; History
holds visits, which were missing from it. The schedule form is gone: nothing ever ran what it saved.

