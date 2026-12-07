---
id: TASK-6
title: Add bare-minimum zsh fallback config
status: To Do
assignee: []
created_date: '2026-12-07T03:47:00Z'
labels: []
milestone: m-1
dependencies: []
ordinal: 6000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Per decision-3: .zprofile/.zshrc with PATH/Homebrew (brew shellenv) and sane defaults only, for programs that cannot use fish. Decide stow placement (new zsh package or into config package). No prompt framework, no aliases, no plugins.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 zsh launches with working PATH/Homebrew env from a non-fish context
<!-- AC:END -->
