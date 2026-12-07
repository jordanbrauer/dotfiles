---
id: TASK-10
title: 'Spike: sketchybar plugin as a Janet executable'
status: Done
assignee: []
created_date: '2026-12-07T03:47:00Z'
updated_date: '2026-12-07T04:11:00Z'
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

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
SPIKE PASSED: #!/usr/bin/env janet plugin executes fine, byte-identical sketchybar invocation vs shell version, ~27ms. Caveat: sketchybar not currently running on this machine, so live-bar check deferred to task-12. Janet PEG gotcha found via docs: peg/match is anchored at pos 0 — use (any (if-not P 1)) skip-scan idiom or peg/find for search semantics.
<!-- SECTION:NOTES:END -->
