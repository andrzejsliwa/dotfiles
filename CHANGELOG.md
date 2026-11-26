# Changelog

All notable changes to these dotfiles, newest first. Dates are commit dates.
Entries describe what each commit actually changed, not just its message.

## 2026-11-26

### Added
- `CHANGELOG.md`.
- `bin/_platform`: shared helper sourced by `bin/*` — detects the platform
  (macOS / WSL / Linux), loads Homebrew from `/opt/homebrew`, `/usr/local` or
  Linuxbrew, lists stow packages (`common_*` plus `osx_*` or `wsl_*`) and
  creates real `~/bin`, `~/.config`, `~/.local/{share,state}`, `~/.bashrc.d`
  and `~/.ssh` dirs before stowing so stow doesn't fold them into the repo.
- `osx_git` / `wsl_git` packages providing a per-platform git credential
  helper (`osxkeychain` on macOS, Windows Git Credential Manager on WSL),
  included from the common git config via `[include] path = platform`.
- `osx_iterm`: Catppuccin Mocha (WSL) iTerm2 dynamic profile and color
  preset, and a brew entry for the Ubuntu Mono Nerd Font.

### Changed
- `bin/install`: Homebrew is installed only if none of the known prefixes has
  it; apt steps (build-essential, apt repositories, apt packages) run only on
  Linux; brew formulas install one at a time, skipping already-installed ones
  and reporting failures at the end instead of aborting; the Opera symlink is
  created only on WSL.
- `bin/uninstall` no longer installs Homebrew/stow or changes ulimit — it
  just removes apt packages (Linux only) and brew formulas.
- `bin/link` / `bin/unlink` stow the packages for the current platform
  (previously always `common_*` + `wsl_*`), and `bin/link` fails early if
  stow is missing.
- Bash: hardcoded `/home/linuxbrew` and `/home/andrzejsliwa` paths replaced
  with the detected Homebrew prefix / `$HOMEBREW_PREFIX` / `$HOME`;
  `BROWSER`, `op.exe` alias and the aws-vault `pass` backend are only set
  where they apply; `wtp`, `pyenv` and `try.rb` are only initialised when
  installed.
- pipenv completion uses argcomplete when available (pipenv >= 2026.5
  dropped `_PIPENV_COMPLETE`) and falls back to the old mechanism.
- git: `gh` credential helper is looked up on `PATH`; the global Windows
  credential manager setting moved to `wsl_git`.
- zellij: `theme_dir` removed so the default `~/.config/zellij/themes` is
  used.
- Neovim plugin versions updated (`lazy-lock.json`).

## 2026-08-02

### Added
- `common_try` package: installs `try` via brew and runs
  `try init ~/src/tries` in the shell.

## 2026-06-10

### Added
- `common_doom` package: Doom Emacs config with corfu/vertico completion,
  treemacs, workspaces, multiple-cursors, parinfer, vterm, magit, lookup,
  eval and Clojure / Emacs Lisp / Markdown / Org / shell support; extra
  packages (expand-region, crux, transpose-frame, zoom-window, modalka,
  clj-refactor); brew deps (emacs, ripgrep, fd, coreutils); and a
  `KEYBINDINGS.md` reference.
- Doom Emacs AI tools: `claude-code-ide` (Claude Code over vterm with the MCP
  editor bridge, `SPC o c`) and `gptel` with an Anthropic backend. The API
  key is read from `ANTHROPIC_API_KEY`, resolving `op://` references through
  the 1Password CLI and caching the result for the session.
- `e` command: opens files in a shared Emacs daemon (starting it in the
  background on first use, waiting up to ~15s for it) in a terminal frame;
  `ee`, `e-logs` (tail the daemon log in `~/.local/state/emacs`) and
  `e-stop` (shut the daemon down). `EDITOR` / `VISUAL` set to `e`,
  overriding the earlier `EDITOR=nvim`.
- `TERM=xterm-direct` for 24-bit color in terminal Emacs, only outside tmux
  and only when that terminfo entry exists.
- `wsl_kanata` package: Kanata config where tapping Space types a space and
  holding it acts as Ctrl (`tap-hold-press`, 200ms), the Windows Kanata
  executable, and shell functions to run it from WSL in the background
  (`sac` / `space-as-control`), follow its log (`sac-logs`) and kill it via
  `taskkill.exe` (`sac-stop`).
- tmux cheatsheet (`~/.config/tmux/cheatsheet.md`).
- `tm` / `taskmaster` aliases for Task Master; Doom's `~/.config/emacs/bin`
  added to `PATH`.

### Changed
- Midnight Commander panel width and user-menu entry order.

## 2026-03-20

### Added
- Neovim: Go files use real tabs (tabstop/shiftwidth 8, no expandtab, no
  listchars).
- Shell init for `try.rb` (`~/src/tries`) and `~/.cargo/bin` on `PATH`.

### Changed
- Midnight Commander panel width.

## 2025-12-14

### Changed
- `bin/link` runs stow with `--verbose=2`.
- Neovim plugin versions updated.

## 2025-11-04

### Added
- `bin/install` adds apt repositories listed in packages' `.apt.repos/`
  directories (installing `software-properties-common` first if needed)
  before installing apt packages.
- `wslu` from `ppa:wslutilities/wslu`.
- WSL: `~/bin/opera` symlink to Windows Opera GX, used as `BROWSER` and
  `xdg-open`.

### Changed
- Neovim: format-on-save enabled (`vim.g.autoformat = true`).
- lazygit config migrated from the old `git.paging` setting to the new
  `git.pagers` list.
- Midnight Commander panel width.

## 2025-11-03

### Added
- `common_zellij` package: Zellij config and Catppuccin theme.
- `wtp` (from `satococoa/tap`) for git worktrees, with its shell init.

### Fixed
- Zellij `theme_dir` pointed at another person's macOS path; set to the
  local themes dir.

### Removed
- Midnight Commander history file, which contained local paths, deleted and
  gitignored.

## 2025-10-27 – 2025-11-02

### Changed
- ble.sh updated to a newer 0.4.0-devel build (new fzf/skim integrations,
  readline config, Catppuccin Mocha scheme) and moved from
  `~/.local/share/ble.sh` to `~/.local/share/blesh`, with `.bashrc.d`
  updated to load it from there.
- Neovim brew deps: added `node` and `luarocks`; plugin versions updated.

### Fixed
- Removed ble.sh runtime files (`run/<user>@<host>/...`) and ble.sh docs that
  had been committed; `run/` is now gitignored.

## 2025-09-27 – 2025-09-30

### Added
- `~/.opencode/bin` on `PATH`; `.claude/settings.local.json` added to the
  global git ignore.

### Changed
- Ruby: rbenv replaced with mise (Ruby 3.4.5 instead of 3.3.0); apt build
  dependencies added (imagemagick, libvips, libyaml-dev).
- Terminal font: Iosevka Term replaced with Ubuntu Mono Nerd Font.
- Neovim: indent guides disabled (snacks `indent.enabled = false`).
- Midnight Commander panel width and user-menu order.

## 2025-08-20

### Added
- Initial import: GNU Stow based dotfiles with a `Makefile`,
  `bin/install` / `uninstall` / `link` / `unlink`, `update_sources.sh`,
  `CLAUDE.md` and a Windows Terminal `terminal.json`.
- Cross-platform packages: atuin, bash (ble.sh, starship and `.bashrc.d`
  snippets), fzf, git (with lazygit), Midnight Commander, node (nvm), Neovim
  (LazyVim), python (pyenv), ruby, secrets (1Password), terraform, thefuck,
  tmux, zoxide.
- macOS packages: bash (silences the deprecation warning), iTerm, ssh
  config. WSL packages: ssh agent bridge with `fix-ssh-agent`, win32yank.
- `bin/install` prints each apt and brew package list as it installs it.
