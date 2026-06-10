# tmux Cheatsheet

**Prefix**: `Ctrl+A`

---

## Sessions

| Binding | Action |
|---------|--------|
| `prefix S` | Choose session (interactive list) |
| `prefix o` | SessionX — fuzzy session switcher (see SessionX section) |
| `prefix ^D` | Detach from session |
| `prefix *` | Toggle synchronize-panes (type in all panes simultaneously) |

---

## Windows

| Binding | Action |
|---------|--------|
| `prefix ^C` | New window (opens in `$HOME`) |
| `prefix H` | Previous window |
| `prefix L` | Next window |
| `prefix ^A` | Last window (toggle) |
| `prefix ^W` / `prefix w` | List windows |
| `prefix "` | Choose window |
| `prefix r` | Rename current window |

---

## Panes — Splitting

| Binding | Action |
|---------|--------|
| `prefix \|` / `prefix v` | Split vertically (new pane right) |
| `prefix _` | Split horizontally (new pane below) |

---

## Panes — Navigation

| Binding | Action |
|---------|--------|
| `prefix h` | Select pane left |
| `prefix j` | Select pane down |
| `prefix k` | Select pane up |
| `prefix l` | Select pane right |
| `prefix x` | Swap pane with next |
| `prefix z` | Zoom / unzoom current pane |
| `prefix P` | Toggle pane border status |

---

## Panes — Resizing (repeatable)

| Binding | Action |
|---------|--------|
| `prefix ,` | Resize left 20 |
| `prefix .` | Resize right 20 |
| `prefix -` | Resize down 7 |
| `prefix =` | Resize up 7 |

---

## Pane Management

| Binding | Action |
|---------|--------|
| `prefix c` | Kill current pane |

---

## Copy Mode (vi keys)

| Binding | Action |
|---------|--------|
| `prefix [` | Enter copy mode |
| `v` | Begin selection |
| `y` | Yank selection → system clipboard (tmux-yank) |
| `Y` | Paste clipboard into pane (tmux-yank) |
| `Alt+y` | Yank selection and paste immediately (tmux-yank) |
| `q` / `Esc` | Exit copy mode |

**Normal mode (outside copy mode):**

| Binding | Action |
|---------|--------|
| `prefix y` | Yank current line to clipboard |
| `prefix Y` | Yank current pane's working directory |

---

## Global (No Prefix)

| Binding | Action |
|---------|--------|
| `Ctrl+N` | Popup: Neovim — create new Obsidian note (`:ObsidianNew`) |
| `Ctrl+Q` | Popup (90%×85%): Neovim — search Obsidian vault (`:ObsidianSearch`) |

---

## Miscellaneous

| Binding | Action |
|---------|--------|
| `prefix R` | Reload tmux config (`~/.config/tmux/tmux.conf`) |
| `prefix ^L` | Refresh client |
| `prefix :` | Open command prompt |
| `prefix ^X` | Lock server |

---

## Plugin: tmux-which-key — Interactive Menu

> `prefix Space` — opens the which-key popup guide

All prefix bindings are navigable from this menu. Submenus:

| Key | Submenu |
|-----|---------|
| `w` | Windows (switch, new, rename, split, kill) |
| `p` | Panes (navigate, swap, zoom, resize, kill) |
| `s` | Sessions |
| `b` | Buffers |
| `c` | Copy actions |
| `C` | Client |
| `?` | List all keys |

---

## Plugin: tmux-sessionx — Session Manager

> `prefix o` — open SessionX fuzzy picker

| Key (inside picker) | Action |
|--------------------|--------|
| `Enter` | Switch to / create session |
| `Ctrl+T` | Toggle tree mode |
| `Ctrl+W` | Toggle window mode |
| `Ctrl+X` | Open dotfiles path (`~/dotfiles`) |
| `Ctrl+R` | Rename session |
| `Alt+Backspace` | Kill session |
| `Ctrl+E` | New window in current session |
| `Ctrl+F` | New window via zoxide path |
| `?` | Toggle preview |
| `Ctrl+U` / `Ctrl+D` | Scroll preview up / down |
| `Ctrl+P` / `Ctrl+N` | Select previous / next |
| `Ctrl+B` | Go back |

---

## Plugin: tmux-fzf — FZF Interface

> `prefix F` — launch tmux-fzf

Manages sessions, windows, panes, commands, key bindings, clipboard history, and processes via fzf.

---

## Plugin: tmux-fzf-url — URL Picker

> `prefix u` — open URL picker (searches last 2000 lines)

| Key (inside picker) | Action |
|--------------------|--------|
| `Enter` | Open URL in browser |
| `Ctrl+Y` | Copy URL to clipboard |

---

## Plugin: tmux-thumbs — Hint Picker

> `prefix Space` — enter thumbs mode (hint-based text selection)

Press the displayed hint letter(s) to copy the matched text to the clipboard.

---

## Plugin: tmux-resurrect — Session Persistence

| Binding | Action |
|---------|--------|
| `prefix Ctrl+S` | Save current session to disk |
| `prefix Ctrl+R` | Restore last saved session |

---

## Plugin: tmux-continuum — Auto Save/Restore

No keybindings — runs automatically.
- Auto-saves every 15 minutes
- Auto-restores on tmux start (`@continuum-restore on`)
- Neovim sessions restored via resurrect strategy

---

## Status Bar (top)

Displays (right): **application** · **session name** · **date/time** (`YYYY-MM-DD HH:MM`)  
Theme: **Catppuccin Mocha**

---

## TPM — Plugin Manager

| Binding | Action |
|---------|--------|
| `prefix I` | Install new plugins |
| `prefix U` | Update all plugins |
| `prefix Alt+u` | Remove unlisted plugins |
