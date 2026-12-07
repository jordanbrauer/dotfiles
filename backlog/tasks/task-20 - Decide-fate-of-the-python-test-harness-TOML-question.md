---
id: TASK-20
title: Decide fate of the python test harness (TOML question)
status: Done
assignee: []
created_date: '2026-12-07T18:16:00Z'
updated_date: '2026-12-07T18:19:00Z'
labels: []
milestone: m-3
dependencies: []
ordinal: 20000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
tests/test_television.py is the only remaining python script (the pi-sessions .py ports landed in task-14). It tests cable channel TOML + bash command syntax, which needs a TOML parser. Janet has no stdlib TOML parser; options: (a) keep python (already in install list; zero new deps) — current state; (b) hand-roll a TOML subset in janet (risk of silent mis-parse weakening the tests); (c) add a pinned, well-tested jpm TOML dependency and port both the tests and lint's TOML validation. Also note lint's TOML step currently shells out to python3 tomllib (81 files).
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Decision recorded in backlog decisions
- [ ] #2 If ported: janet tests cover the same assertions and lint no longer needs python3 for TOML
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Ported with Tomlin (decision-5). tests/test_television.py deleted; bin/test/television.janet covers channel TOML structure, bash -n per command, and the mounts fixture (315 assertions). lint TOML validation now bin/lib/tomlcheck.janet. python3 no longer on the lint/test path.
<!-- SECTION:NOTES:END -->
