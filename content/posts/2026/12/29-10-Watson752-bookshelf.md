---
title: 3D Bookshelf
date: 2026-12-29 10:09:20 +00:00
tags:
  - Watson752
  - GitHub Actions
draft: false
repo: https://github.com/Watson752/bookshelf
marketplace: https://github.com/marketplace/actions/3d-bookshelf
version: v1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The GitHub Action "bookshelf" creates an animated 3D bookshelf visualization from a list of book titles. It fetches cover and page count information from Hardcover and Open Library APIs, or generates a simple cover if unavailable. The action uses ray tracing to render the shelf in C++, updating only changed parts of the image each time. Users can add or remove books and change their status directly through the GitHub Actions UI, without modifying any files.
---


Version updated for **https://github.com/Watson752/bookshelf** to version **v1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/3d-bookshelf) to find the latest changes.

## Action Summary

The GitHub Action "bookshelf" creates an animated 3D bookshelf visualization from a list of book titles. It fetches cover and page count information from Hardcover and Open Library APIs, or generates a simple cover if unavailable. The action uses ray tracing to render the shelf in C++, updating only changed parts of the image each time. Users can add or remove books and change their status directly through the GitHub Actions UI, without modifying any files.

## What's Changed

## 3D Bookshelf v1

Turns a list of books into an animated 3D bookshelf for your GitHub profile README. Each book slides out, turns to show its cover, and goes back.

### What's in it
- **Ray traced in C++20** on the CPU, with perspective, soft shadows and a slight shine
- **Light and dark versions** that follow the reader's GitHub theme
- **Real covers** from Hardcover (optional key), or from Open Library if there's no key
- **Thickness from page count**, so longer books look thicker
- **Each picture stays under GitHub's 4 MB limit**: about 15 seconds of drawing per book
- **Edit your shelf from the Actions tab**: add, change status, remove or redraw, without touching a file
- Pictures go on their own branch with a single commit, so old ones don't fill up your repo

### Quick start
1. Add `books.yml` to your profile repo
2. Copy [`examples/profile-workflow.yml`](https://github.com/Watson752/bookshelf/blob/main/examples/profile-workflow.yml) to `.github/workflows/bookshelf.yml`
3. Push, then add the `<picture>` snippet from the [README](https://github.com/Watson752/bookshelf#use-it-on-your-profile)

```yaml
- uses: Watson752/bookshelf@v1
```

Ideas and bugs are welcome in [Issues](https://github.com/Watson752/bookshelf/issues).
