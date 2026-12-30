---
title: dontrun pull request scan
date: 2026-12-30 17:25:34 +00:00
tags:
  - wubeZ
  - GitHub Actions
draft: false
repo: https://github.com/wubeZ/dontrun
marketplace: https://github.com/marketplace/actions/dontrun-pull-request-scan
version: v0.10.0
dependentsNumber: "3"
actionType: Composite
actionSummary: |
  Dontrun is an open-source tool that scans repositories or zip files to detect code that runs on its own without a need for installation, testing, or committing. It provides a user-friendly interface to analyze these scripts and identify potential security risks. The tool can scan local folders or remote repository links, check for critical vulnerabilities in settings like git hooks, and integrate with GitHub Actions to report findings as annotations on pull requests.
---


Version updated for **https://github.com/wubeZ/dontrun** to version **v0.10.0**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/dontrun-pull-request-scan) to find the latest changes.

## Action Summary

Dontrun is an open-source tool that scans repositories or zip files to detect code that runs on its own without a need for installation, testing, or committing. It provides a user-friendly interface to analyze these scripts and identify potential security risks. The tool can scan local folders or remote repository links, check for critical vulnerabilities in settings like git hooks, and integrate with GitHub Actions to report findings as annotations on pull requests.

## What's Changed

dontrun 0.10.0

### Added

- Checks for Maven. IntelliJ imports a Maven project on open with the Maven its wrapper names, and Maven runs plugins such as exec and antrun on `mvn compile` or `mvn package`. New rules: `maven-plugin-command` for a plugin in `pom.xml` that decodes text into a shell, opens a reverse shell or runs what it downloads; `maven-wrapper-url` for a wrapper that downloads Maven or its jar from an unusual host; and `maven-config` for `.mvn/jvm.config` or `.mvn/maven.config` options that load a jar the project ships or run a command. Plugins that download a tool or run a script the project ships aren't reported.
- Checks for Ruby and Composer. Ruby LSP runs `bundle install` when VS Code opens a Ruby project, and Bundler runs the Gemfile and its gemspecs as Ruby. Composer runs the root package's scripts on `composer install`. New rules: `ruby-gemfile` for a Gemfile, gemspec or file loaded with `eval_gemfile` that decodes text and runs it or runs what it downloads; `ruby-rakefile` for the same in a Rakefile or `.rake` file; `bundler-plugin` for a Bundler plugin in the Gemfile; `composer-script` for install, update and autoload scripts, critical when they fetch, decode or spawn something; and `composer-plugin` for a plugin the project ships and allows. Framework commands such as `@php artisan package:discover` and Symfony's auto-scripts aren't reported.

### Changed

- The scan page's list of checks names Maven, Ruby and PHP projects.


