---
title: Hammerhall Verdandi
date: 2027-01-01 19:12:46 +00:00
tags:
  - Hammerhall
  - GitHub Actions
draft: false
repo: https://github.com/Hammerhall/hammerhall-verdandi
marketplace: https://github.com/marketplace/actions/hammerhall-verdandi
version: v0.3.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Verdandi automates dependency analysis by comparing changes in a project's dependency tree before and after a pull request. It generates concise comments indicating the number of library versions changed, including new additions, removals, and downgrades. Verdandi ensures that pull requests are not marked as red due to minor changes in dependencies and does not modify them, providing clear insights into what the pull request modifies in terms of dependency versions and their impact on the project.
---


Version updated for **https://github.com/Hammerhall/hammerhall-verdandi** to version **v0.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/hammerhall-verdandi) to find the latest changes.

## Action Summary

Verdandi automates dependency analysis by comparing changes in a project's dependency tree before and after a pull request. It generates concise comments indicating the number of library versions changed, including new additions, removals, and downgrades. Verdandi ensures that pull requests are not marked as red due to minor changes in dependencies and does not modify them, providing clear insights into what the pull request modifies in terms of dependency versions and their impact on the project.

## What's Changed

Two more languages: **Python** and **GitHub Actions**.

- Python: `uv.lock`, `poetry.lock`, `Pipfile.lock`, `pylock.toml` and `requirements.txt`. The bot runs neither pip nor uv. First comes what matters more than a version: another index, a wheel on a foreign server while the file still says PyPI, other contents under the same version, a package without a ready-made wheel, which runs its code when installed. Where versions are not pinned it says “not checked”. [One page about it](https://github.com/Hammerhall/hammerhall-verdandi/blob/main/docs/python.md).
- GitHub Actions: `uses:` in workflows and in `action.yml`. Another owner, a tag instead of a SHA, a new commit under the old version number, different versions in different files. The bot does not verify the version comment next to a SHA, and says so. [One page about it](https://github.com/Hammerhall/hammerhall-verdandi/blob/main/docs/github-actions.md).
- Fixed for npm. If a package moved from a registry to Git and its old checksum stayed in the file, the bot, since v0.2.0, said “different source, same contents (checksums match)”. npm does not check the checksum of a package from Git, so nothing vouched for the contents. Now it is an alarm: “same version, different source, no checksum to compare”. If the bot reads npm files for you, we recommend taking this release.
- Still one comment, and [one job](https://github.com/Hammerhall/hammerhall-verdandi/blob/main/docs/python.md#add-it) is enough for all languages except Maven.
- New names in `ecosystems`: `pip`, `uv` and `github-actions`, as in Dependabot. With `auto` the new parts appear by themselves when a pull request touches such files.
- A file made to keep the reader busy forever is dropped after a while: “not checked, reading it takes too long”.
- Two spellings of one version, such as `1` and `1.0`, always stand in the same order in the comment; before, it could change from run to run.

When you take this release, put the same new SHA in both `uses:` lines: the file handed from job to job has changed. To wake the bot for the new languages, add their files to `paths`.

---

## По-русски

Ещё два языка: **Python** и **действия GitHub**.

- Python: `uv.lock`, `poetry.lock`, `Pipfile.lock`, `pylock.toml` и `requirements.txt`. Ни pip, ни uv бот не запускает. Первым — то, что важнее версии: другой индекс, колесо с чужого сервера, хотя в файле по-прежнему PyPI, другое содержимое под той же версией, пакет без готового колеса, который при установке исполнит свой код. Где версии не закреплены, он пишет «не проверено». [Страница о нём](https://github.com/Hammerhall/hammerhall-verdandi/blob/main/docs/ru/python.md).
- Действия GitHub: `uses:` в файлах проверок и в `action.yml`. Другой владелец, метка вместо SHA, новый коммит под старым номером, разные версии в разных файлах. Комментарий с версией рядом с SHA бот не проверяет и говорит об этом сам. [Страница о них](https://github.com/Hammerhall/hammerhall-verdandi/blob/main/docs/ru/github-actions.md).
- Исправлено для npm. Если пакет вместо реестра стали брать из Git, а прежняя контрольная сумма осталась в файле, бот начиная с v0.2.0 писал «источник другой, содержимое то же (суммы совпали)». У пакетов из Git npm сумму не сверяет, так что за содержимое никто не ручался. Теперь это тревога: «версия та же, источник другой, сверить суммы нельзя». Если бот читает у вас файлы npm, советуем взять этот выпуск.
- Комментарий по-прежнему один, и всем языкам, кроме Maven, хватает [одной задачи](https://github.com/Hammerhall/hammerhall-verdandi/blob/main/docs/ru/python.md#как-подключить).
- Новые имена в `ecosystems`: `pip`, `uv` и `github-actions`, как у Dependabot. При `auto` новые части появятся сами, когда пул-реквест тронет такие файлы.
- Разбор файла, который сделан так, чтобы его читали вечно, обрывается: «не проверено, разбор занял слишком много времени».
- Две записи одной версии, например `1` и `1.0`, теперь всегда стоят в комментарии в одном порядке; раньше он мог меняться от запуска к запуску.

Когда возьмёте этот выпуск, поставьте один и тот же новый SHA в обеих строках `uses:`: файл, который задачи передают друг другу, изменился. Чтобы бот просыпался на новые языки, допишите их файлы в `paths`.

