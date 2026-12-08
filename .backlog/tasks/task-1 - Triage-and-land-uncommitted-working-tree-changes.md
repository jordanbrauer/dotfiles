---
id: TASK-1
title: Triage and land uncommitted working-tree changes
status: Done
assignee: []
created_date: '2026-12-07T03:46:00Z'
updated_date: '2026-12-07T03:56:00Z'
labels:
  - planning
milestone: m-0
dependencies: []
ordinal: 1000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
13 modified files (+115/-33) at survey time. Review each file individually; commit, stash, or discard deliberately. Some changes may be Finch-related (task-3) or secret-bearing (env.nu → task-2) — never 'git add -A'. DECIDED (user 2026-12-07): backlog/ + AGENTS.md get committed to the repo.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Working tree is clean (or remaining changes are consciously deferred with a note)
- [ ] #2 No secrets staged or committed
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
4 commits: backlog planning artifacts, README/gitignore/helix/zk-project updates, finch removal, television tests. Consciously deferred: env.nu (holds keys, deleted in task-8) and gitconfig coderabbit.machineId (machine-local state written by coderabbit CLI into the stowed gitconfig — needs a permanent home decision, e.g. local include; revisit in M5 overlays).
<!-- SECTION:NOTES:END -->
