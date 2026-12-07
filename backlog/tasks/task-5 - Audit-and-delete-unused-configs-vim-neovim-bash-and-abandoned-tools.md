---
id: TASK-5
title: Audit and delete unused configs (vim/neovim/bash and abandoned tools)
status: Done
assignee: []
created_date: '2026-12-07T03:47:00Z'
updated_date: '2026-12-07T03:59:00Z'
labels: []
milestone: m-1
dependencies: []
ordinal: 5000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Delete vim/ package (.vimrc), nvim config, and the CONFIRMED-abandoned tools: psysh and gitui (user-confirmed 2026-12-07). nap, code, bottom, jrnl etc. stay unless found unused during the audit. Remove corresponding Makefile/brew entries (psysh formula, gitui) and README sections (psysh section, Codi mention).
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 vim/, nvim config deleted
- [ ] #2 Each remaining config dir is confirmed in-use
- [ ] #3 Makefile install list and README pruned to match
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Deleted vim/, nvim, psysh, gitui configs (commit bc93851) + Makefile/README/.gitignore pruning. Removed 4 dangling symlinks from $HOME. nap/code/bottom/jrnl retained (in use).
<!-- SECTION:NOTES:END -->
