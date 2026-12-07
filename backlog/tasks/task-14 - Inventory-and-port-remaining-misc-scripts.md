---
id: TASK-14
title: Inventory and port remaining misc scripts
status: Done
assignee: []
created_date: '2026-12-07T03:47:00Z'
updated_date: '2026-12-07T04:20:00Z'
labels: []
milestone: m-3
dependencies: []
ordinal: 14000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Full sweep for anything missed: todo/.todo.actions.d/{morning,scrum,eod,nav}, tests/test_television.py (keep python? port?), television channel commands (bash-based by design per README — confirm leave-alone), zk helpers, git hooks if any. Produce inventory list, then port what's in scope per decision-4.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Inventory doc lists every script in repo with port/keep decision
- [ ] #2 In-scope scripts ported
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Inventory in doc-2 with per-script port/keep decisions. 10 more scripts ported (6 tv + 4 todo actions), dropping jq/yq/python3 deps from those paths. Gotcha list appended to doc-2 (janet-sh ^ is concat not stderr; protect returns [ok val]; slice strict; os/date 0-indexed; \033 is NUL not ESC...). Remaining shell: sketchybar (task-12) + deliberate keeps.
<!-- SECTION:NOTES:END -->
