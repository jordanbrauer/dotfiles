---
id: TASK-15
title: Design untracked secrets layout and committed templates
status: To Do
assignee: []
created_date: '2026-12-07T03:47:00Z'
labels: []
milestone: m-4
dependencies: []
ordinal: 15000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Per decision-2: define where secrets live (e.g. config/.config/fish/secrets.fish for fish + a plain KEY=value env file for non-fish contexts/tools), gitignore rules, and a committed template/example file documenting required keys (OPENAI, ANTHROPIC, LINEAR, ...). Must also cover the 'overlay' concept: private-but-not-secret local overrides (work gitconfig, machine-specific tweaks).
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Layout documented in repo
- [ ] #2 Templates committed; real values gitignored
<!-- AC:END -->
