---
id: TASK-19
title: Move machine-local gitconfig state to untracked include
status: To Do
assignee: []
created_date: '2026-12-07T03:57:00Z'
labels: []
milestone: m-4
dependencies: []
ordinal: 19000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
coderabbit CLI writes machineId into the stowed ~/.gitconfig, causing a perpetual dirty diff. Add [include] path = ~/.gitconfig.local to the tracked gitconfig and move coderabbit.machineId (and future machine-local git state) there. gitconfig.local is untracked; M5 secrets/overlay installer (task-16) should ensure it exists.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 ~/.gitconfig (stowed) has no machine-local state
- [ ] #2 git config --get coderabbit.machineId still resolves via include
<!-- AC:END -->
