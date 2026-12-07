---
id: decision-3
title: zsh fallback config is bare minimum (PATH/Homebrew env only)
date: '2026-12-07T03:46:00Z'
status: accepted
---
## Context

Some programs/contexts cannot use fish as a shell. We need a zsh fallback but want to avoid re-growing a full zsh configuration.

## Decision

Bare minimum only: `.zprofile`/`.zshrc` providing PATH/Homebrew environment (`brew shellenv`) and sane defaults so tools launched outside fish work. No prompt framework, no aliases, no plugins.

## Consequences

- Interactive zsh sessions will be spartan by design.
- If needs grow, revisit explicitly rather than accreting config.
