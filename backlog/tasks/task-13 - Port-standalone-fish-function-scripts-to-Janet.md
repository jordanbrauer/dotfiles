---
id: TASK-13
title: Port standalone fish-function scripts to Janet
status: To Do
assignee: []
created_date: '2026-12-07T03:47:00Z'
labels: []
milestone: m-3
dependencies: []
ordinal: 13000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Candidates: code_open (used by kitty keybind), ghpr, gi, y, zk_add, zk_ls, zk_open, zk_present, zk_save, zk_tag_ls. Keep thin fish wrappers only where fish integration genuinely requires it (decision-4); pure scripts become janet executables on PATH.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Each candidate is either ported to janet or documented as must-stay-fish with reason
<!-- AC:END -->
