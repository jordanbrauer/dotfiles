---
id: TASK-18
title: Document and end-to-end test the fresh-install flow
status: To Do
assignee: []
created_date: '2026-12-07T03:47:00Z'
labels: []
milestone: m-4
dependencies:
  - TASK-16
  - TASK-17
ordinal: 18000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Rewrite README setup for the Janet-driven flow (clone -> bootstrap janet -> janet install -> prompts). Test on a clean machine or fresh user account: symlinks, secrets prompts, zsh fallback, sketchybar, fish. Update backlog docs with results.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 README reflects the new flow
- [ ] #2 Clean-environment install succeeds end to end
<!-- AC:END -->
