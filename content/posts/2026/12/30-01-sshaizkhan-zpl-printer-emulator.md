---
title: ZPL Printer Emulator
date: 2026-12-30 01:02:38 +00:00
tags:
  - sshaizkhan
  - GitHub Actions
draft: false
repo: https://github.com/sshaizkhan/zpl-printer-emulator
marketplace: https://github.com/marketplace/actions/zpl-printer-emulator
version: v6.17.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  ZPL Printer Emulator is a free virtual Zebra printer solution that listens on TCP port 9100. It renders ZPL II labels in real-time and simulates various printer behaviors such as paper out, head open, ribbon out, and connection faults. This tool helps developers test label printing without a physical printer and provides detailed diagnostics to troubleshoot issues. It supports multiple platforms including web app, desktop apps for Windows, macOS, and Linux, and can be used in automated tests and CI.
---


Version updated for **https://github.com/sshaizkhan/zpl-printer-emulator** to version **v6.17.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/zpl-printer-emulator) to find the latest changes.

## Action Summary

ZPL Printer Emulator is a free virtual Zebra printer solution that listens on TCP port 9100. It renders ZPL II labels in real-time and simulates various printer behaviors such as paper out, head open, ribbon out, and connection faults. This tool helps developers test label printing without a physical printer and provides detailed diagnostics to troubleshoot issues. It supports multiple platforms including web app, desktop apps for Windows, macOS, and Linux, and can be used in automated tests and CI.

## What's Changed

### Changed
- The roll of labels beside the printer is as thick as the labels on it: each has the same paper thickness, so 20 labels are only a few layers. Before, every full roll had the same size.

### Fixed
- A QR code (`^BQ`) keeps every `|` in its data. They were left out, so `WIFI:S:My|Net;;` was read as another network. Such a code can be a little larger than on a printer when most of its data is digits or capital letters.
- Designer: values of variables, tables and format fields with a `>` are printed as they are in Code 128, those with a `\` in a text box, and those with a `<` in a `^TB`. `A>B` was read as `A`, and `AC\DC` was printed as `ACDC`. A text keeps its backslashes when it is put into a text box.
- Text blocks in font 0 stay in their width in small sizes, also with several spaces or an indent. A space was read as 0 dots wide, so lines got too many words.
- The lines of `^TB` are as far apart with an accent, several spaces or a `<` as without.
- A `^FB` that reads upwards and is justified to the right at `^FO` stays at its place with several spaces. It was one line further left.
- `\&` in a text without a text block is printed. It was left out.
- `^IL` is moved by `^LH`, like all other fields.
- A client that keeps sending over TCP, without a pause of 100 ms, gets its labels and replies after half a second. It got none before it stopped.
- An HTTP `POST` to the printer port is answered with 507 when [the printer is full](https://github.com/sshaizkhan/zpl-printer-emulator/blob/v6.17.1/docs/api.md#a-full-printer). It was a success, although the label was refused.
- When the port of a printer is taken at the start, the log, the web app and `/api/printers` tell so. The printer was off without a reason.
- Names that `/api/roll`, `labels/wait` and the other requests do not know are refused, such as `?txt=Order`. They were ignored, and a test found any label.
- A Set-Get-Do command can arrive in pieces also after a command with parameters, such as `~SD15`.
- Headless mode no longer writes `PRINTING RESUMED` for each label on a roll.
- The check tells which characters of a text the emulator cannot print, such as Cyrillic ones in font 0. They were missing on the label without a word.
- The check reads graphics and fonts in binary form (`~DYR:LOGO,B,G`) as the printer does. It had an error for each byte that looks like a command.
- Barcodes with placeholders such as `{{ean}}` pass the check, also those that can only have digits. The GitHub Action failed.
- Designer: a text that goes on after the last one (`^FT` without a position) is shown where it is printed, and moved from there. It was in the corner.
- Designer: what comes after a recalled format (`^XF`) is shown with the settings of the format, as it is printed.
- Designer: storing a label as a format keeps the font and size of all labels after it, also when another format comes between.
- Designer: a new number of a format field (`^FN`) counts when it is typed completely. After the first digit, the field could take the value of another one.
- Send ZPL and the designer open files in UTF-16, which Windows PowerShell and Notepad can save.
- Diagnostics no longer show "Not printed" for a label that was printed without one barcode.
- MicroPDF417 (`^BF`) with 6 to 8 digits in mode 0 and MaxiCode (`^BD`) in the modes 5 and 6 [are printed](https://github.com/sshaizkhan/zpl-printer-emulator/blob/v6.17.1/README.md#limitations). They were left out.
- `^BU` with `N` for the check digit no longer has it in the text below the bars.
- UPC-A, UPC-E, EAN-13 and EAN-8 as GS1 DataBar (`^BR` with 7 to 10) have the right height. They were 25 dots high.
- The GitHub Action and the GitLab template only warn about a format (`^XF`) that is stored in another file, as [their guide](https://github.com/sshaizkhan/zpl-printer-emulator/blob/v6.17.1/docs/github-action.md) says.
- `^JMB` [doubles the size of a label](https://github.com/sshaizkhan/zpl-printer-emulator/blob/v6.17.1/docs/api.md#settings-for-later-labels), as on a printer. It was ignored.
- `^LT` also counts for the labels after it, like `^LS`.
- A character that belongs to no image in the data of `^GF`, `~DG` or `~DY` is ignored, and the check tells about it. The whole label was not printed.
- A QR code that is one of several (`^FDD0304...`) keeps every `|` too, and `fields` has its data without the instructions before it.
- The check tells which characters font 0 does not have in all character sets, and not only with `^CI28`.
- The check reads the width of bars and squares in mm and inches (`^MU`). It said that wide bars are too thin, and nothing about thin ones.
- The check accepts a field at the right edge of the label that `^FW` justifies to the right.
- The AppImage gets its icon also when another entry of the app menu cannot be read, such as a link to an app that was removed.
- The HTTP API refuses other values than `true` and `false` for `escapes` and `data`, and a `text` or `barcode` that is given twice. They were ignored.

