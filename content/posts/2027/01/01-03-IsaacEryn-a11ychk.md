---
title: A11y Check
date: 2027-01-01 03:07:34 +00:00
tags:
  - IsaacEryn
  - GitHub Actions
draft: false
repo: https://github.com/IsaacEryn/a11ychk
marketplace: https://github.com/marketplace/actions/a11y-check
version: v1.4.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **A11y Check** is an open-source web accessibility auditing tool that dual-maps all violations to both WCAG 2.2 and KWCAG 2.2, with Korean-language remediation guides for all 33 KWCAG 2.2 checkpoints. It generates automatic or manual reports on compliance, provides detailed reports in Markdown/JSON format, and offers a Chrome extension for real-time inspection of current pages with violations highlighted.
---


Version updated for **https://github.com/IsaacEryn/a11ychk** to version **v1.4.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/a11y-check) to find the latest changes.

## Action Summary

**A11y Check** is an open-source web accessibility auditing tool that dual-maps all violations to both WCAG 2.2 and KWCAG 2.2, with Korean-language remediation guides for all 33 KWCAG 2.2 checkpoints. It generates automatic or manual reports on compliance, provides detailed reports in Markdown/JSON format, and offers a Chrome extension for real-time inspection of current pages with violations highlighted.

## What's Changed

### 한국어

**검사하지 못한 URL이 하나라도 있으면 잡이 실패합니다.** 지금까지는 일부 URL이 열리지 않아도 나머지 결과만으로
통과할 수 있었습니다. 404나 접근 차단 화면처럼 HTTP 400 이상으로 응답한 페이지도 이제 채점하지 않고 검사하지
못한 URL로 셉니다. 오류 화면은 짧아서 위반이 거의 없어, 실제 페이지를 보지 못하고도 높은 점수가 나왔기
때문입니다. 몇 개였는지는 새 출력 `failed-urls`로 읽을 수 있고, `fail-on: none`이면 경고만 남깁니다.

준수율이 달라질 수 있습니다. axe가 모범 사례로 분류한 규칙 10개(`scope-attr-valid`, `empty-table-header`, `tabindex`,
`accesskeys`, `skip-link`, `empty-heading`, `aria-dialog-name`, `aria-text`, `aria-treeitem-name`,
`presentation-role-conflict`)를 위반이 아니라 권고로 셉니다. 준수율도 웹 보고서와 같은 방식으로 집계해, 오디오와
비디오가 없는 페이지는 관련 성공기준을 해당 없음으로 봅니다. 사이트 수준 검사에서 실패한 항목과, 자동으로
가리지 못해 사람이 봐야 하는 규칙은 작업 요약에 따로 나옵니다.

`lang: en`을 주면 작업 요약과 로그가 영어로 나옵니다. 기본값은 그대로 한국어입니다. 영어 결과는 WCAG 2.2
성공기준만 싣고, 2.2에서 폐기된 4.1.1에만 해당하는 검사는 권고로 보여 줍니다.

영어 화면과 출력에서 점수를 "compliance"라고 부르던 것을 "automated pass rate"로 바꿨습니다. 웹 보고서와 PDF,
CSV, 알림 메일, AI 수정 요청 문서, Action 작업 요약과 출력 설명, MCP 텍스트, 크롬 확장, 영어 문서가 모두 해당합니다. 자동 검사와
점검자 판정을 합친 값은 "combined pass rate", KWCAG 검사항목별 값은 "page pass rate"로 부릅니다. "compliance"는
법적 준수나 WCAG 적합 판정으로 읽힐 수 있는데, 이 수치는 자동으로 확인한 항목 가운데 통과한 비율일 뿐이기 때문입니다.

기계가 읽는 이름은 그대로입니다. JSON의 `complianceRate`와 `automatedComplianceRate`, Action 출력 `compliance-rate`는
바뀌지 않아 워크플로를 고칠 필요가 없습니다. 한국어 화면과 출력도 그대로입니다.

**영어 KWCAG CSV의 열 머리글 "Page compliance rate (%)"가 "Page pass rate (%)"로 바뀌었습니다.** 열 이름으로 값을
찾는 스크립트가 있다면 새 머리글로 고쳐야 합니다.

### English

**The job now fails when any URL could not be scanned.** Until now a run could pass on the remaining pages even though
some URLs never loaded. Pages that answer with HTTP 400 or above, such as a 404 or an access-denied screen, are no
longer scored either and count as unscanned. Error screens are short and rarely contain violations, so a run could
score high without ever seeing the real page. The new output `failed-urls` holds the count, and `fail-on: none` only
prints a warning.

Your pass rate may change. Ten rules that axe classifies as best practice (`scope-attr-valid`, `empty-table-header`,
`tabindex`, `accesskeys`, `skip-link`, `empty-heading`, `aria-dialog-name`, `aria-text`, `aria-treeitem-name`,
`presentation-role-conflict`) are now advisories instead of violations. The rate is also computed the same way as in the
web report, so pages without audio or video treat the related criteria as not applicable. Failed site-level checks, and
rules the scan could not decide and a person has to review, are listed separately in the job summary.

Set `lang: en` to get the job summary and logs in English; the default is still Korean. English output lists WCAG 2.2
success criteria only, and checks that map only to 4.1.1, which WCAG 2.2 removed, appear as advisories.

English screens and output no longer call the score "compliance"; it is now the "automated pass rate". This covers
the web report and PDF, the CSV export, alert emails, the AI fix request, the Action job summary and its output descriptions,
MCP text, the Chrome extension, and the English docs. The figure that adds reviewer judgments to the automated checks
is the "combined pass rate", and the per-checkpoint KWCAG figure is the "page pass rate". "Compliance" can read as a
legal or WCAG conformance judgment, while the number is only the share of automatically checked items that passed.

Machine-readable names are unchanged: `complianceRate` and `automatedComplianceRate` in JSON and the Action output
`compliance-rate` stay as they are, so workflows need no edits. Korean screens and output are unchanged as well.

**The column header of the English KWCAG CSV, "Page compliance rate (%)", is now "Page pass rate (%)".** Scripts that
look up that column by its header text need the new name.

