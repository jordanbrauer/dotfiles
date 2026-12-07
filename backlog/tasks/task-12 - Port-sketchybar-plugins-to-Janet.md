---
id: TASK-12
title: Port sketchybar plugins to Janet
status: To Do
assignee: []
created_date: '2026-12-07T03:47:00Z'
labels: []
milestone: m-3
dependencies:
  - TASK-10
  - TASK-11
ordinal: 12000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Convert remaining plugins (calendar, cpu, front_app, memory, space, volume; k8s.sh is deleted with Finch) plus shared files (colors.sh, globalstyles.sh, icons.sh, sketchybarrc, items/) — decide how much shared config stays shell-sourced vs moves to a janet module.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 All sketchybar plugins run as janet executables
<!-- AC:END -->
