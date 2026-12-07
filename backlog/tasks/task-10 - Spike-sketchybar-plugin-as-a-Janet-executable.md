---
id: TASK-10
title: 'Spike: sketchybar plugin as a Janet executable'
status: To Do
assignee: []
created_date: '2026-12-07T03:47:00Z'
labels: []
milestone: m-3
dependencies: []
ordinal: 10000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Confirm sketchybar accepts a plugin with #!/usr/bin/env janet shebang (plugins are plain executables, expected fine). Port ONE plugin (e.g. battery.sh) as proof: check output format, startup latency, and error behavior in sketchybar logs. Decision-4 gates the full port on this.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 One janet plugin runs in sketchybar indistinguishably from the .sh version
<!-- AC:END -->
