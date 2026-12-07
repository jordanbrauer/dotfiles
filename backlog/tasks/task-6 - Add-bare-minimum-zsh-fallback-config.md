---
id: TASK-6
title: Add bare-minimum zsh fallback config
status: Done
assignee: []
created_date: '2026-12-07T03:47:00Z'
updated_date: '2026-12-07T03:59:00Z'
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

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
New zsh/ stow package: .zprofile (brew shellenv + juliaup PATH, replacing juliaup's self-managed .zshrc block) and .zshrc (EDITOR=hx, history, compinit). Originals backed up to /tmp/zsh-backup. Verified: brew+julia on PATH in login shell, EDITOR set interactively. Committed in 8d457c0.
<!-- SECTION:NOTES:END -->
