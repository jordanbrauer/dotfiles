# .dotfiles

Here lay a currated list of the tools I use or have used at one point in time or
another. Consider this my _virtual toolbelt_, full of the well worn & maintained
trappings of a hacker. Perhaps they will be as useful to you, dear reader, as
they are to me.

_Happy hacking!_

## Setting Up

These instructions are for new macOS machines with Homebrew installed.
Fish is my primary shell, Helix is my editor, and Nushell remains available as
a fallback. Legacy Vim/Neovim configurations are retained, not actively maintained.

1. Clone this repository into the home directory.
    ```shell
    git clone git@github.com:jordanbrauer/dotfiles.git ~/.dotfiles
    ```
2. Install all necessary dependencies.
    ```shell
    make install
    ```
    This installs the curated formulae, casks, and npm language servers in the
    `Makefile`; it does not reproduce every application on my machine.
3. Review the proposed symlinks before applying them.
    ```shell
    make sync-check
    # Only after resolving conflicts and reviewing the preview:
    make sync
    ```
    On macOS, create `~/Library/Application Support/nushell` first if it does
    not exist. Never use `stow --adopt` to resolve conflicts automatically.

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

Run the focused regression checks with Python 3.11+ and Bash:

```shell
PYTHONDONTWRITEBYTECODE=1 python3 -m unittest discover -s tests -v
```

These check channel shell syntax and mocked macOS/Linux mount listings without
running channel actions or reading private services.

> **Warning**
> These configurations make use of [Nerd Font](https://www.nerdfonts.com/cheat-sheet)
> gylphs. Make sure to use a font that supports dev icons.

## Syncing New Configurations

Add portable files to the existing Stow packages (`config`, `git`, `todo`,
`nb`, `misc`, or `vim`). Only a new top-level package needs an entry in the
`Makefile` `sync` target.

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

### Keeping private changes local

Secrets and work-specific edits may remain in the working tree. Do not stage the
whole checkout: review and stage explicit files or hunks, then inspect
`git diff --cached` and scan that exact snapshot before publishing. Ignore rules
neither protect tracked files nor prevent Stow from linking an ignored file.
Keep authentication state, shell secrets, histories, and logs out of new imports.
Moving private configuration into external overlays is a separate future cleanup.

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

Fish is my primary shell while I get accustomed to it. The
[Nushell](https://www.nushell.sh/) configuration is retained as a fallback.

## Editor ([Helix](https://helix-editor.com/))

Helix is the only editor I currently use. Its configuration includes Biome,
TypeScript, ESLint, HTML, Markdown, Lua, and PHP language-server dependencies,
installed through Homebrew and npm by `make install`.

The historical Vim/Neovim configurations remain in the repository, but their
plugin dependencies (including Go-installed `gopls`) are not maintained by this pass.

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

Useful for shell scripts and Television channels, alongside Nushell's structured data tools.

### [op](https://1password.com/downloads/command-line/)

The 1Password CLI. Great for scripting all kinds of authentication.

### [psysh](https://psysh.org/)

An improved PHP REPL.

Also used with Neovim & [Codi](https://github.com/metakirby5/codi.vim) as an
interactive scratchpad. A mix between a REPL & editor.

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

`jq` but for CSVs. Pretty great, but Nushell kind of replaces the need for it.
