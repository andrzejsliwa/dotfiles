# Changelog

## 2026-11-26

### Added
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
