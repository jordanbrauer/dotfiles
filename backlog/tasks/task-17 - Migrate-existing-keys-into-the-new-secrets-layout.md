---
id: TASK-17
title: Migrate existing keys into the new secrets layout
status: To Do
assignee: []
created_date: '2026-12-07T03:47:00Z'
labels: []
milestone: m-4
dependencies:
  - TASK-2
  - TASK-15
ordinal: 17000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Move the keys stashed in task-2 from their temporary location into the layout defined in task-15; verify fish (and non-fish contexts) pick them up; remove any leftover plaintext copies.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Keys live only in the final untracked location(s)
- [ ] #2 Tools using the keys work
<!-- AC:END -->
