---
title: Export website
date: 2026-12-30 01:03:26 +00:00
tags:
  - EDM115
  - GitHub Actions
draft: false
repo: https://github.com/EDM115/website-export-action
marketplace: https://github.com/marketplace/actions/export-website
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The Website Export Action automates the process of exporting a rendered webpage as various formats such as PDF, Markdown, plain text, and images using Chrome's headless browser. It can be run locally with Node.js or used in GitHub Actions workflows to save files to a specified output directory. The action supports long pages by automatically detecting content sections and handling virtualized lists and recycled rows during scrolling.
---


Version updated for **https://github.com/EDM115/website-export-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/export-website) to find the latest changes.

## Action Summary

The Website Export Action automates the process of exporting a rendered webpage as various formats such as PDF, Markdown, plain text, and images using Chrome's headless browser. It can be run locally with Node.js or used in GitHub Actions workflows to save files to a specified output directory. The action supports long pages by automatically detecting content sections and handling virtualized lists and recycled rows during scrolling.

## What's Changed

# Website Export Action v1.0.0
The first stable release is here ! 🎉  
I originally made this action because a single Notion page containing API documentation was so obnoxiously long & JS-heavy that my browser crashed trying to render it on a machine with 16 GB of RAM.  
What started as a workaround for that particular page has now been completely rewritten in TypeScript and turned into a much more capable website export tool.  
Ideally, all you need to provide is a URL and the format(s) you want.

## 🚀 Getting started
```yaml
- name: Export a website
  id: export
  uses: EDM115/website-export-action@v1
  with:
    webpage: https://example.com/
    format: md,pdf,png

- name: Upload exported files
  uses: actions/upload-artifact@v7
  with:
    name: website-export
    path: ${{ steps.export.outputs.paths }}
```

## ✨ What's new
### Automatic page detection
- Automatically detect the main scrollable container, including nested panels
- Detect virtualized content by observing how the page changes while scrolling
- Identify individual rows and their unique identifiers
- Handle recycled elements, including rows without explicit IDs
- Distinguish between growing documents and virtualized lists
- Automatically choose the appropriate capture method

Manual overrides are still available through `virtualized`, `scroll-container` and `block-selector` for more unusual websites.

### Multiple export formats
You can now request multiple formats in a single run, using the same browser session :

| Format | Output |
| --- | --- |
| `pdf` | PDF document |
| `png` | Lossless screenshot |
| `jpg`, `jpeg` | JPEG screenshot |
| `webp` | WebP screenshot |
| `md` | Markdown document |
| `txt` | Plain text |
| `html` | HTML snapshot |
| `mhtml` | Chrome web archive |
| `raw` | Both MHTML and HTML |

Simply separate them with commas, ex `pdf,md,png,raw`.

### Better support for ridiculously long pages
- Automatically split oversized screenshots into numbered tiles
- Limit the number of pixels held in each screenshot buffer
- Capture and stitch virtualized content before the website discards it
- Stream PDF output and process large Markdown documents in batches
- Dynamically account for new content loaded while scrolling
- Expand nested scroll containers for full-document captures
- Optionally block images, videos, audio and fonts to reduce memory usage

### Improved cleanup and ad blocking
The `complete` cleanup mode now uses [Ghostery's ad-blocking engine](https://github.com/ghostery/adblocker) with three maintained filter lists :
- [EasyList](https://easylist.to/)
- [EasyPrivacy](https://easylist.to/)
- [HaGeZi Multi Light](https://github.com/hagezi/dns-blocklists)

Filter lists are downloaded in parallel, cached and periodically refreshed, with fallback rules available when downloads fail.  
Cleanup also handles cookie banners, recurring popups, floating widgets, sticky headers and fixed navigation bars. You can hide additional elements using your own CSS selectors through `hide`.

#### Ad-blocking benchmarks
The following results were obtained locally using Chrome 159 :

| Test | Cleanup disabled | Previous `complete` mode | v1.0.0 `complete` mode |
| --- | ---: | ---: | ---: |
| [AdBlock Tester](https://adblock-tester.com/) | 43/100 | 51/100 | **100/100** |
| [TurtleCute](https://adblock.turtlecute.org/) | 5% | 13% | **98%** |

These results are indicative and may vary depending on your environment, the websites being tested and future filter list updates.

### Local CLI
You can now use the action directly on your machine, without running a GitHub Actions workflow or installing project dependencies :
```zsh
node dist/index.js --webpage 'https://example.com/' --format pdf,md,png
```

Every action input is also available as a CLI flag. Node.js 24+ and a compatible browser are required.

### More configuration options
15 new inputs have been added to give you more control over the export process :

| Input | Default |
| --- | --- |
| `output-dir` | `.` |
| `hide` | Empty |
| `expand` | `true` |
| `block-media` | `false` |
| `wait-for` | Empty |
| `scroll-container` | Automatic |
| `virtualized` | `auto` |
| `block-selector` | Automatic |
| `max-scroll-steps` | `2000` |
| `scroll-delay` | `80` ms |
| `timeout` | `300` seconds |
| `width` | `1366` |
| `height` | `900` |
| `tile-height` | `8192` |
| `quality` | `85` |

## 🐛 Bug fixes and improvements
- Fix `clean: complete` failing because of an incompatible browser automation API
- Fix exports hanging on websites with continuous network activity or DOM mutations
- Fix timeouts on pages without a `<main>` element
- Fix missing content caused by fixed-height application layouts
- Fix repeated headers and overlays in virtualized screenshots
- Fix missing or duplicated rows when scrolling through recycled content
- Fix relative links and image URLs in Markdown exports
- Improve code blocks, tables and disclosure handling in Markdown
- Prevent cleanup from clicking unrelated buttons or accepting cookie consent
- Improve HTTP error handling, filename validation and temporary file cleanup
- Prevent output directories from escaping the workspace through symlinks or path traversal
- Reuse an existing Chrome installation when available
- Automatically download and cache a compatible Chrome for Testing version when needed

## 🛠️ Under the hood
- Complete rewrite in TypeScript with strict type checking
- Replace `@vercel/ncc` with [tsdown](https://tsdown.dev/)
- Bundle the action into a single standalone ESM JavaScript file
- Use `tsrs` for type checking
- Add type-aware Oxlint with [`edm115-lint`](https://github.com/EDM115/edm115-lint) & Oxfmt
- Update dependencies
- Add comprehensive documentation and troubleshooting instructions
- Add a new SVG logo

## 🧪 Testing
All 28 automated tests passed locally, including browser integration tests against the standalone distribution :
- Exported 30,000 documentation blocks with a 96 MiB Node.js heap limit
- Captured all 2,000 rows of a virtualized list recycling just 32 DOM elements
- Verified a dynamically growing 36-page document across five screenshot tiles
- Verified pixel continuity across screenshot boundaries with recurring overlays
- Tested delayed content, persistent network requests, invalid inputs, timeouts and output conflicts
- Verified reproducible builds

## ⚠️ Upgrading from v0.0.4
Existing single-format workflows should generally continue to work, but there are a few changes to be aware of :
- Oversized screenshots are automatically split into numbered files
- The existing `name` and `path` outputs refer to the first exported file
- The new `paths` output contains every exported file, separated by newlines
- Use `output-dir` to specify a directory and `name` for the filename
- Invalid inputs and unsuccessful HTTP responses now fail the action explicitly
- The action fails when it reaches the configured scroll limit before reaching the bottom of the page

If you're uploading artifacts, switching from `steps.export.outputs.path` to `steps.export.outputs.paths` is recommended.

## Known limitations
- Automatic detection is heuristic and some websites may still require manual selectors
- Virtualized PDFs are image-based and don't contain selectable text
- MHTML and `raw` exports are unavailable in virtualized mode because Chrome can only archive currently mounted content
- Extremely large or resource-intensive websites can still exhaust Chrome's available memory
- Authentication-protected content requires an accessible session

---

Check out the [README](https://github.com/EDM115/website-export-action#readme) for the complete documentation, configuration options and examples.  
**Full Changelog** : https://github.com/EDM115/website-export-action/compare/v0.0.4...v1.0.0
