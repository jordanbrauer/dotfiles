---
id: decision-2
title: 'Secrets: prompt-at-install into untracked local files; no 1Password'
date: '2026-12-07T03:46:00Z'
status: accepted
---
## Context

Secrets (OPENAI/ANTHROPIC/LINEAR API keys) currently live only in the uncommitted working copy of `nushell/env.nu`. Options were: 1Password CLI templates, age/git-crypt encryption in-repo, a separate private overlay repo, or untracked local files with installer prompts.

## Decision

No 1Password dependency. Secrets live in untracked local files (e.g. `fish/secrets.fish` and a plain `KEY=value` env file for non-fish contexts), which are gitignored. The Janet installer detects missing secret files and prompts for values at install time, writing them locally. Templates documenting the required keys are committed.

## Consequences

- Nothing sensitive is ever committed; the repo stays publishable.
- Fresh installs require interactive prompting (or pre-seeded files).
- Must extract existing keys from the `env.nu` working copy BEFORE nushell deletion (M1 task).
