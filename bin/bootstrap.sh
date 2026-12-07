#!/bin/sh
# Bootstrap the dotfiles tooling on a fresh machine.
#
# POSIX sh, no bashisms. Installs Homebrew (if missing), Janet + jpm,
# and the Janet project dependencies, then hands off to the Janet CLI.
#
# Usage: sh bin/bootstrap.sh

set -eu

log() { printf '==> %s\n' "$*"; }

# --- Homebrew ---------------------------------------------------------------
if ! command -v brew >/dev/null 2>&1; then
    log "installing Homebrew"
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    # Make brew available for the rest of this script (Apple Silicon path).
    if [ -x /opt/homebrew/bin/brew ]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
    fi
else
    log "Homebrew already installed"
fi

# --- Janet ------------------------------------------------------------------
if ! command -v janet >/dev/null 2>&1; then
    log "installing janet (includes jpm)"
    brew install janet
else
    log "janet already installed: $(janet --version)"
fi

# --- Janet dependencies -----------------------------------------------------
# `jpm install` in the project dir should pull deps from project.janet;
# verify each import afterwards and install explicitly as a fallback.
repo_root=$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)

log "installing janet dependencies"
(cd "$repo_root/bin" && jpm install)

if ! janet -e '(import sh)' >/dev/null 2>&1; then
    log "fallback: installing janet-sh explicitly"
    jpm install https://github.com/andrewchambers/janet-sh.git
fi
if ! janet -e '(import spork)' >/dev/null 2>&1; then
    log "fallback: installing spork explicitly"
    jpm install https://github.com/janet-lang/spork.git
fi
if ! janet -e '(import tomlin)' >/dev/null 2>&1; then
    log "fallback: installing tomlin explicitly"
    jpm install https://github.com/pyrmont/tomlin.git
fi

log "bootstrap complete"
log "next: make install && make sync-check && make sync"
