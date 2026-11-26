# Changelog

All notable changes to these dotfiles, newest first. Dates are commit dates.

## 2026-11-26

### Added
- `CHANGELOG.md`.
- `bin/_platform`: shared helper for `bin/*` scripts — detects the platform
  (macOS / WSL / Linux), loads Homebrew from any standard prefix and selects
  stow packages (`common_*` plus `osx_*` or `wsl_*`).
- `osx_git` / `wsl_git` packages providing a per-platform git credential
  helper (`osxkeychain` on macOS, Git Credential Manager on WSL), included
  from the common git config via `[include] path = platform`.
- `osx_iterm`: Catppuccin Mocha (WSL) dynamic profile, color preset and
  Ubuntu Mono Nerd Font brew entry.

### Changed
- `bin/install`, `bin/uninstall`, `bin/link`, `bin/unlink` are now
  platform-aware: apt steps only run on Linux, macOS gets `osx_*` packages,
  brew formulas install one at a time so a single failure doesn't abort the
  list, and real `~/bin`, `~/.config`, `~/.ssh`, … dirs are created before
  stowing so stow doesn't fold them into the repo.
- Bash config made portable between macOS and WSL: Homebrew loaded from
  `/opt/homebrew`, `/usr/local` or Linuxbrew; hardcoded `/home/...` paths
  replaced with `$HOME` / `$HOMEBREW_PREFIX`; WSL-only bits (Opera browser,
  `op.exe`, aws-vault `pass` backend) are guarded; optional tools (`wtp`,
  `pyenv`, `try`) are only initialised when installed.
- pipenv completion supports both argcomplete (pipenv >= 2026.5) and the
  legacy `_PIPENV_COMPLETE` mechanism.
- git `gh` credential helper no longer hardcodes the Linuxbrew path.
- zellij uses the default theme dir instead of a hardcoded Linux path.
- Neovim: updated `lazy-lock.json` plugin versions.

## 2026-08-02

### Added
- `common_try` package: `try` ephemeral workspace manager (brew formula and
  shell init).

## 2026-06-10

### Added
- `common_doom` package: Doom Emacs config (`init.el`, `config.el`,
  `packages.el`), brew dependencies and a `KEYBINDINGS.md` reference.
- Doom Emacs: Claude Code integration (`claude-code-ide`) and `gptel` via the
  `:tools llm` module.
- `e`, `ee`, `e-logs`, `e-stop` commands for working with the Emacs daemon;
  `EDITOR=e`.
- `TERM=xterm-direct` so Doom Emacs gets truecolor in the terminal.
- `wsl_kanata` package: space-as-control keyboard layout for Kanata on
  Windows, with the Kanata executable bundled and `sac` / `sac-logs` /
  `sac-stop` aliases to start it, tail its log and stop it.
- tmux cheatsheet (`~/.config/tmux/cheatsheet.md`).
- `tm` / `taskmaster` aliases for Task Master; Doom's `~/.config/emacs/bin`
  added to `PATH`.

### Changed
- Midnight Commander panel layout tweaks.

## 2026-03-20

### Added
- Neovim: Go files use tabs (tabstop/shiftwidth 8, no expandtab).
- `try.rb` shell init and `~/.cargo/bin` on `PATH`.

## 2025-12-14

### Changed
- `bin/link` runs stow with `--verbose=2`.
- Neovim plugin versions updated.

## 2025-11-04

### Added
- `bin/install` supports per-package apt repositories (`.apt.repos/`) and
  installs `software-properties-common` when needed.
- `wslu` (from the `ppa:wslutilities/wslu` repository) for WSL integration.
- Opera GX (Windows) used as `BROWSER` / `xdg-open` on WSL.

### Changed
- lazygit, Midnight Commander and Neovim option tweaks.

## 2025-11-03

### Added
- `common_zellij` package: Zellij config with Catppuccin theme.
- `wtp` for managing git worktrees.

### Fixed
- Zellij `theme_dir` pointed at another user's path.

### Removed
- Midnight Commander history file from the repo (now gitignored).

## 2025-10-27 – 2025-11-02

### Changed
- ble.sh updated (new fzf/skim integrations, Catppuccin Mocha scheme).
- Neovim plugin versions updated.

### Fixed
- ble.sh setup; removed bundled ble.sh docs and machine-specific runtime files
  that had been committed by mistake.

## 2025-09-27 – 2025-09-30

### Added
- opencode on `PATH`; `.claude/settings.local.json` ignored globally in git.

### Changed
- Ruby: switched from rbenv to mise (Ruby 3.4.5), with extra build
  dependencies (imagemagick, libvips, libyaml-dev).
- Terminal font: Iosevka replaced with Ubuntu Mono Nerd Font.
- Neovim: indent guides disabled.

## 2025-08-20

### Added
- Initial import of the GNU Stow-based dotfiles with `Makefile` and
  `bin/install`, `bin/uninstall`, `bin/link`, `bin/unlink` scripts and
  `update_sources.sh`.
- Cross-platform packages: atuin, bash (with ble.sh and starship), fzf, git,
  Midnight Commander, node, Neovim (LazyVim), python, ruby, secrets,
  terraform, thefuck, tmux, zoxide.
- macOS packages: bash, iTerm, ssh. WSL packages: ssh, win32yank.
- `bin/install` prints each apt and brew package list as it installs it.
