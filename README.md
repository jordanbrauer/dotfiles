# .dotfiles

Here lay a currated list of the tools I use or have used at one point in time or
another. Consider this my _virtual toolbelt_, full of the well worn & maintained
trappings of a hacker. Perhaps they will be as useful to you, dear reader, as
they are to me.

_Happy hacking!_

## Setting Up

These instructions are for new macOS machines with Homebrew installed.
Fish is my primary shell and Helix is my editor.

1. Clone this repository into the home directory.
    ```shell
    git clone git@github.com:jordanbrauer/dotfiles.git ~/.dotfiles && cd ~/.dotfiles
    ```
2. Bootstrap the tooling: installs Homebrew (if missing), Janet, and the
    Janet dependencies. POSIX sh, safe to re-run.
    ```shell
    make bootstrap
    ```
3. Install all necessary dependencies (curated brew formulae/casks and npm
    language servers; orchestrated by `bin/dotfiles.janet`).
    ```shell
    make install
    ```
4. Materialize secrets: prompts for the keys declared in `secrets/` and
    writes them to untracked, gitignored files (see *Secrets & overlays*).
    ```shell
    make secrets
    ```
5. Review the proposed symlinks before applying them.
    ```shell
    make sync-check
    # Only after resolving conflicts and reviewing the preview:
    make sync
    ```
    Never use `stow --adopt` to resolve conflicts automatically.

### Additional prerequisites

- Install the licensed **Berkeley Mono** font separately for Kitty. Sketchybar's
  **SF Pro** font is included in the cask list.
- Install the GitHub dashboard extension separately: `gh extension install dlvhdr/gh-dash`.
  Its existing local configuration is not imported here because it mixes personal
  and work settings.
- Kitty shortcuts also reference `pom`, `nap`, and `pi`; install these separately
  from their respective projects. Their installation sources are not yet recorded.
- Docker/Compose/Kubernetes installation is intentionally left unchanged and
  unmanaged by this target pending a separate decision.
- The npm command installs into the currently active Node environment. With
  `fnm`, select the intended Node version before running `make install`.
- Existing `hledger` and `luarocks` entries are retained pending review; the target
  is not a declaration that every historical tool is still actively used.
- Optional Television channels need their corresponding tools: AWS CLI, Docker,
  `kubectl`, Cargo, `fc-list` (Fontconfig), and `tldr` are not installed by this
  target. Channels can also depend on local credentials, services, and data.

### Television action safety

The imported channels retain their existing behavior, including destructive
Docker/Kubernetes/Git actions. Review an action before running it. The `databases`
channel previews the selected entry from `~/.pg_service.conf`, which can reveal
credentials stored there. Environment, history, and session previews may also
show private data; avoid sharing their output.

Channel commands explicitly run under Bash, independently of the interactive
shell. The mount browser lists already-mounted filesystems; it does not mount
or unmount drives.

`make test` covers these channels: it validates every channel command's bash
syntax and the mounts channel against mocked `df` output, without running
channel actions or reading private services.

> **Warning**
> These configurations make use of [Nerd Font](https://www.nerdfonts.com/cheat-sheet)
> gylphs. Make sure to use a font that supports dev icons.

## Configuration

[`dotfiles.toml`](dotfiles.toml) is the single source of truth for the tooling.
Nothing here lives in code:

| Key | Used by |
|---|---|
| `packages` | `make sync` / `sync-check` (stow packages at the repo root) |
| `[stow] target`, `flags` | stow invocation (`--no-folding` keeps mixed dirs real) |
| `[brew] formulae`, `casks` | `make install` |
| `[npm] globals` | `make install` |
| `post_install` | argv arrays run at the end of `make install` |
| `[[secrets.files]]` | `make secrets` prompts + `make check-secrets` scan |
| `[secrets] gitconfig_local` | untracked machine-local git config |

Edit the TOML, not the janet code. `make doctor` validates the schema and
cross-checks it against the repo (package dirs exist, templates exist, secret
paths are gitignored); `make lint` parses it. `make install-check` prints what
`make install` would run without executing anything.

## Syncing New Configurations

Add portable files to the existing Stow packages (`config`, `git`, `todo`,
`nb`, `misc`, `zsh`, or `local`). A new top-level package needs an entry in
the `packages` list in [`dotfiles.toml`](dotfiles.toml).

```shell
make sync-check
# After reviewing the preview and resolving conflicts:
make sync
```

Sync uses `--no-folding` to keep mixed configuration directories real and link
individual files instead of directing future state/private files into the repo.
This does not automatically resolve existing file conflicts. Back up and compare
local files before replacing any with links; do not copy whole configuration trees.
Fish and Television imports deliberately omit private files and work-only channels.

### Secrets & overlays

Secrets live in untracked, repo-resident files that Stow links into place like
everything else (ignore rules keep them out of git; Stow links them regardless):

| File | Lands at | Purpose |
|---|---|---|
| `config/.config/fish/secrets.fish` | `~/.config/fish/secrets.fish` | `set -gx` secrets, sourced by fish |
| `config/.config/secrets.env` | `~/.config/secrets.env` | `KEY=value` secrets for non-fish contexts (zsh sources it) |
| `git/.gitconfig.local` | `~/.gitconfig.local` | machine-local git state, `[include]`d by the tracked gitconfig |

Templates in `secrets/` declare the required keys. `make secrets` prompts for
each value and writes the real files with `chmod 600` (existing files are
skipped unless `--force`). Add new keys to the templates, not to tracked config.

### Checks and CI

| Target | What it does |
|---|---|
| `make lint` | shellcheck (sh/bash), `fish -n`, `zsh -n`, TOML parse (tomlin), janet parse+compile (no execution) |
| `make test` | janet regression tests (`bin/test/`): parsing helpers, secret handlers, television channels |
| `make doctor` | repo consistency: packages vs README, secrets-template parity, stow link integrity, exec bits, janet version. `--formulae` also verifies brew formulae exist (network) |
| `make install-check` | prints the brew/npm commands from `dotfiles.toml` without running them |
| `make check` | `lint` + `test` + `check-secrets` — the pre-push gate |

CI (`.github/workflows/ci.yml`, `macos-latest`) runs lint, tests, a stow
dry-run against a scratch `$HOME`, and a `gitleaks` scan of full history.
A weekly job re-checks that every brew formula/cask in
`bin/lib/install.janet` still exists.

Janet dependencies are pinned by commit in `bin/project.janet` — bump them
deliberately after testing.

Never stage these files. Do not `git add -A`: review and stage explicit files
or hunks, then inspect `git diff --cached` before publishing. Before any push,
run `make check-secrets` — it sweeps every commit for the current secret values
(names only, never values) and refuses to pass if anything leaked.

## Terminal ([kitty](https://sw.kovidgoyal.net/kitty/))

It's fast, sleak, fully configurable, scriptable.. what's not to love? Plus,
_cats_.

### [starship](https://starship.rs/)

Configuring a beautiful prompt has never been easier...

### [pfetch](https://github.com/dylanaraps/pfetch)

Minimalistic system information. An alternative to fetch, neofetch, etc.

### [vivid](https://github.com/sharkdp/vivid)

Properly configure colours for `ls` output in a consistent manner.

## Shell ([Fish](https://fishshell.com/))

Fish is my primary shell. A bare-minimum zsh fallback exists for programs
that cannot use fish.

## Editor ([Helix](https://helix-editor.com/))

Helix is the only editor I currently use. Its configuration includes Biome,
TypeScript, ESLint, HTML, Markdown, Lua, and PHP language-server dependencies,
installed through Homebrew and npm by `make install`.

## Package Managers

How I install my tools.

### [Composer](https://getcomposer.org/doc/faqs/how-to-install-composer-programmatically.md)

PHP package manager. Not much else to say .. it's great for projects and global
executables.

### [Homebrew](https://brew.sh/)

My choice of package manager as a Mac OS user.

## Other Tools

A bunch of other random tools I've accrued over time on my belt. Some are fun,
and others are essential.

### [bat](https://github.com/sharkdp/bat)

Better `cat(1)`.

### [bottom](https://github.com/ClementTsang/bottom)

`top` and `htop` are fine, but a bit too boring for my liking.

### [choosealicense](https://pypi.org/project/choosealicense-cli/)

I don't like creating repositories with GitHub containing default files. In this
case, a `LICENSE`. It's also annoying to visit [choosealicence.com](https://choosealicense.com/)
everytime.

### [fnm](https://github.com/Schniz/fnm)

`nvm` is too slow, bloated, and confusing. Only really use this for my day-job,
as I don't write much JavaScript otherwise.

### [fzf](https://github.com/junegunn/fzf)

Great for scripting and filtering large amounts of data. Great when you need it
for one-offs, but is sort of replaced by `gum` when you want to write a helper
script that sticks around.

Television is also used for interactive channels and navigation.

### [glow](https://github.com/charmbracelet/glow)

A terminal-based markdown reader. It's absolutely fantastic for reading
`README`s and your own markdown documents.

### [gum](https://github.com/charmbracelet/gum)

A series of elegant helpers to write beautiful shell scripts with. This is a
huge time saver.

### [jq](https://stedolan.github.io/jq/)

A command-line JSON parser, among other things.

Useful for shell scripts and Television channels.

### [op](https://1password.com/downloads/command-line/)

The 1Password CLI. Great for scripting all kinds of authentication.

### [slides](https://github.com/maaslalani/slides)

A markdwn, terminal-based slide deck. Originally I used [`lookatme`](https://pypi.org/project/lookatme/),
but if I am honest, I don't really like installing or using Python (pip)
packages and as such, gladly moved to `slides`.

### [stow](https://www.gnu.org/software/stow/)

Symlink farm manager. This tool is how I sync all the configurations from this
repository into my system. Without this, setting up a new machine would always
be some kind of pain in the ass. Now, I simply clone this repsitory and run the
appropriate `stow` command (kept in the `Makefile`).

### [tldr](https://github.com/tldr-pages/tldr)

A more succicnt `man`.

### [todo.sh](https://github.com/todotxt/todo.txt-cli)

A scriptable, terminal-based todo list.

### [tt](https://github.com/lemnos/tt)

A scriptable, terminal-based typing test.

### [xsv](https://github.com/BurntSushi/xsv)

`jq` but for CSVs.
