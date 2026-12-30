---
title: django-orm-lens
date: 2026-12-30 09:57:25 +00:00
tags:
  - FROWNINGdev
  - GitHub Actions
draft: false
repo: https://github.com/FROWNINGdev/orm-lens
marketplace: https://github.com/marketplace/actions/django-orm-lens
version: v0.23.1
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  ORM Lens is a tool that provides real-time ER diagrams, N+1 detection, and migration-risk checks for Django and SQLAlchemy projects. It can be used without booting either the database or setting up a virtual environment, and supports parsing models from various ORM frameworks including Django, SQLAlchemy, Prisma, Drizzle, Rails, EF Core, TypeORM, Sequelize, GORM, JPA, and Laravel Eloquent. The tool provides a user-friendly interface for viewing model graphs in the sidebar of an editor, with features such as field autocomplete, hover cards, and lint rules to help identify potential issues in database queries and migrations.
---


Version updated for **https://github.com/FROWNINGdev/orm-lens** to version **v0.23.1**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/django-orm-lens) to find the latest changes.

## Action Summary

ORM Lens is a tool that provides real-time ER diagrams, N+1 detection, and migration-risk checks for Django and SQLAlchemy projects. It can be used without booting either the database or setting up a virtual environment, and supports parsing models from various ORM frameworks including Django, SQLAlchemy, Prisma, Drizzle, Rails, EF Core, TypeORM, Sequelize, GORM, JPA, and Laravel Eloquent. The tool provides a user-friendly interface for viewing model graphs in the sidebar of an editor, with features such as field autocomplete, hover cards, and lint rules to help identify potential issues in database queries and migrations.

## What's Changed

> A crafted models.py can no longer stall the model scan.

### Security

- **The model scan no longer stalls on a crafted base list.** A call in a
  class's base list was looked for from every character of a long name, and
  nested calls came off one level per pass, each pass rescanning the whole
  header: a 40 KB `models.py` could hold the scan for about 40 seconds. It now
  takes a fraction of a second. A base list with calls nested more than 64
  deep is left unread; everything else reads as before. Reported by @q7256
  and @zengjiahao-1322 (#547).

