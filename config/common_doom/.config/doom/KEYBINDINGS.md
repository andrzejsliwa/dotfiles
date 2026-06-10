# Keybindings — source of truth for cheat-sheet generation

Two parts:

1. **Sections 1-9** — bindings migrated from `~/.emacs.d.prelude/personal/`
   into Doom on 2026-06-10. Every row maps 1:1 to a binding defined in
   `~/.config/doom/config.el`. Edit there when these change.
2. **Sections 10-33** — standard *Doom Emacs (non-evil)* and *CIDER* bindings.
   These are documented for reference; they're provided by Doom modules and
   CIDER itself, not by your `config.el`.

Together this document is the canonical input for any derived cheat-sheet
(PDF/HTML/org). Format: `Key | Command | Mode/Scope | Source file | Notes`.

---

# Personal bindings (migrated from prelude)

## 1. Global — windows, buffers, navigation, font, fullscreen

| Key           | Command                                          | Mode/Scope | Source file                | Notes |
|---------------|--------------------------------------------------|------------|----------------------------|-------|
| `C-x 2`       | `personal-split-window-vertically-and-other-window` | global  | personal-keybindings.el    | Splits then jumps into the new window. |
| `C-x 3`       | `personal-split-window-horizontally-and-other-window` | global | personal-keybindings.el  | Splits then jumps into the new window. |
| `C-x 4`       | `balance-windows`                                | global     | personal-keybindings.el    | Overrides Emacs default `C-x 4` prefix map. |
| `C-x 5`       | `transpose-frame`                                | global     | personal-keybindings.el    | Overrides Emacs default `C-x 5` (frame) prefix. Requires `transpose-frame` package. |
| `C-q`         | `bury-buffer`                                    | global     | personal-keybindings.el    | Overrides default `quoted-insert`. |
| `M-=`         | `er/expand-region`                               | global     | personal-keybindings.el    | Requires `expand-region` package. |
| `M--`         | `er/contract-region`                             | global     | personal-keybindings.el    | Requires `expand-region` package. |
| `C-w`         | `personal-kill-region-or-backward-kill-word`     | global     | personal-keybindings.el    | Kills region when active, else `backward-kill-word`. |
| `M-i`         | `crux-cleanup-buffer-or-region`                  | global     | personal-keybindings.el    | Requires `crux` package. |
| `M-p`         | `backward-paragraph`                             | global     | personal-keybindings.el    | |
| `M-n`         | `forward-paragraph`                              | global     | personal-keybindings.el    | |
| `M-o`         | `other-window`                                   | global     | personal-keybindings.el    | |
| `C-x m`       | `browse-url-at-point`                            | global     | personal-keybindings.el    | |
| `<s-return>`  | `toggle-frame-fullscreen`                        | global     | personal-keybindings.el    | |
| `C-=`         | `doom/increase-font-size`                        | global     | personal-keybindings.el    | Doom equivalent of `increase-default-font-height`. |
| `C--`         | `doom/decrease-font-size`                        | global     | personal-keybindings.el    | Doom equivalent of `decrease-default-font-height`. |

## 2. Magit

| Key       | Command               | Mode/Scope | Source file             | Notes |
|-----------|-----------------------|------------|-------------------------|-------|
| `C-c G`   | `magit-file-dispatch` | global     | personal-keybindings.el | Magit transient (formerly `magit-file-popup`). |
| `C-c M-g` | `magit-dispatch`      | global     | personal-keybindings.el | Magit transient (formerly `magit-dispatch-popup`). |

## 3. Multiple cursors

| Key            | Command                       | Mode/Scope | Source file              | Notes |
|----------------|-------------------------------|------------|--------------------------|-------|
| `C-S-c C-S-c`  | `mc/edit-lines`               | global     | personal-mutli-cursors.el | Requires Doom `:editor multiple-cursors`. |
| `C->`          | `mc/mark-next-like-this`      | global     | personal-mutli-cursors.el | |
| `C-<`          | `mc/mark-previous-like-this`  | global     | personal-mutli-cursors.el | |
| `C-c C-<`      | `mc/mark-all-like-this`       | global     | personal-mutli-cursors.el | |

## 4. Terminal (vterm)

| Key   | Command       | Mode/Scope | Source file              | Notes |
|-------|---------------|------------|--------------------------|-------|
| `M-m` | `+vterm/here` | global     | personal-keybindings.el  | Doom replacement for `multi-term`. |
| `s-m` | `+vterm/here` | global     | personal-multiterm.el    | Doom replacement for `multi-term`. |

## 5. Workspaces

| Key   | Command                  | Mode/Scope | Source file               | Notes |
|-------|--------------------------|------------|---------------------------|-------|
| `M-q` | `+workspace/switch-right` | global    | personal-perspective.el   | Doom workspaces replace `perspective`/`persp-next`. Overrides default `fill-paragraph`. |

## 6. Window zoom

| Key       | Command            | Mode/Scope | Source file             | Notes |
|-----------|--------------------|------------|-------------------------|-------|
| `C-x C-z` | `zoom-window-zoom` | global     | personal-zoom-window.el | Requires `zoom-window` package. |

## 6a. Project drawer (treemacs)

Provided by Doom's `:ui treemacs` module (replaces prelude's `project-persist-drawer`).

| Key       | Command                   | Mode/Scope | Notes |
|-----------|---------------------------|------------|-------|
| `C-c o p` | `+treemacs/toggle`        | global     | Toggle project sidebar. |
| `C-c o P` | `treemacs-find-file`      | global     | Open the sidebar and reveal the current file. |

## 6b. Claude / Anthropic

In non-evil Doom, `C-c` is the **leader**, so these all live under the leader's
`o` ("open") prefix (which-key will list them).

`claude-code-ide` provides the agentic Claude Code CLI in a vterm buffer with an
MCP bridge (project.el, xref/LSP, imenu, tree-sitter, in-Emacs diffs). Requires
the `claude` CLI on `PATH` (uses the CLI's own login — no API key needed).

`gptel` (chat client) is provided by Doom's `:tools llm` module; `config.el`
only sets Claude as the default backend, resolving the `op://` key in
`$ANTHROPIC_API_KEY` via `op read`.

| Key         | Command                | Mode/Scope | Source            | Notes |
|-------------|------------------------|------------|-------------------|-------|
| `C-c o c`   | `claude-code-ide-menu` | global     | config.el         | Claude Code transient (start/stop/send/diff). Backend: vterm. |
| `C-c o l l` | `gptel`                | global     | `:tools llm`      | Open a gptel chat buffer (default model `claude-opus-4-8`). |
| `C-c o l s` | `gptel-send`           | global     | `:tools llm`      | Send region/buffer to Claude. |
| `C-c o l m` | `gptel-menu`           | global     | `:tools llm`      | gptel transient (model, backend, scope). |
| `C-c o l a` | `gptel-add`            | global     | `:tools llm`      | Add region/buffer to the context. |
| `C-c o l r` | `gptel-rewrite`        | global     | `:tools llm`      | Rewrite region in place. |
| `C-c o l e` | `gptel-quick`          | global     | `:tools llm`      | Quick one-shot explain. |

`gptel-magit` (also from `:tools llm`) adds AI commit-message generation inside
Magit commit buffers.

## 7. Mode-local: dired

| Key   | Command             | Mode/Scope        | Source file        | Notes |
|-------|---------------------|-------------------|--------------------|-------|
| `C-l` | `dired-up-directory` | `dired-mode-map` | personal-dired.el  | Bound after dired loads. |
| `a`   | `dired-find-alternate-file` | `dired-mode-map` | personal-dired.el (config) | Reuses current buffer; enabled via `(put … 'disabled nil)`. |

Dired behavior also migrated from `personal-dired.el`:

- `dired-x` loaded (enables omit mode, `C-x C-j` jump, etc.)
- `dired-hide-details-mode` on by default
- `dired-omit-mode` on by default; omits `.pyc .beam .class .o ~ .dvi .aux .elc .iml`
- `dired-dwim-target` (target = other dired window if visible)
- Recursive deletes & copies set to `always`
- Listing: `-aBhl --group-directories-first` (dirs on top)
- macOS: uses `gls` (coreutils) if installed, so the `--group-directories-first` flag works
- Auto-revert after `dired-do-rename`, `dired-do-copy`, `dired-create-directory`, `wdired-abort-changes`

## 8. Mode-local: clojure / cider / clj-refactor

| Key          | Command                                   | Mode/Scope            | Source file          | Notes |
|--------------|-------------------------------------------|-----------------------|----------------------|-------|
| `RET`        | `cider-repl-newline-and-indent`           | `cider-repl-mode-map` | personal-clojure.el  | |
| `C-<return>` | `cider-repl-return`                       | `cider-repl-mode-map` | personal-clojure.el  | GUI Emacs only — terminals can't send `C-<return>`. |
| `M-RET` / `M-<return>` | `cider-repl-return`             | `cider-repl-mode-map` | added for terminal   | Terminal-safe alternative to `C-<return>`. Both forms bound to cover terminal (character) vs GUI (function-key) encoding. |
| `C-c C-n`    | `cider-pprint-eval-last-sexp-to-comment`  | `clojure-mode-map`    | personal-clojure.el  | |
| `C-c C-m …`  | clj-refactor prefix (full refactor menu)  | `clojure-mode-map`    | personal-clojure.el  | Installed via `cljr-add-keybindings-with-prefix`. See `M-x cljr-describe-refactoring`. |

## 9. Modalka modal layer

Press `<escape>` to toggle `modalka-mode` in the current buffer.
Disabled in: `magit-status-mode`, `magit-popup-mode`, `text-mode`, `term-mode`,
`undo-tree-visualizer-mode`, `comint-mode`, `shell-mode`, `compilation-mode`,
`help-mode`, `calc-mode`, `slime-repl-mode`, `cider-repl-mode`.
Cursor: bar when off, box when on. Mode-line tinted `#562aa6` when on.

### 9.1 Prefix maps (modalka)

| Key | Maps to            | Notes |
|-----|--------------------|-------|
| `c` | `mode-specific-map` (C-c) | Prefix; specific `cX` bindings below shadow it. |
| `x` | `ctl-x-map` (C-x)         | Prefix. |

### 9.2 Prefixed shortcuts (modalka)

| Key  | Sends     | Typical command              |
|------|-----------|------------------------------|
| `SPC` | `C-SPC`  | `set-mark-command`           |
| `cb` | `C-c p b` | `projectile-switch-to-buffer` |
| `cd` | `C-c p d` | `projectile-find-dir`        |
| `cf` | `C-c p f` | `projectile-find-file`       |
| `ck` | `C-c p k` | `projectile-kill-buffers`    |
| `cj` | `C-c M-j` | `cider-jack-in`              |
| `cp` | `C-c p p` | `projectile-switch-project`  |
| `rm` | `C-x r m` | `bookmark-set`               |
| `rb` | `C-x r b` | `bookmark-jump`              |
| `xs` | `C-x C-s` | `save-buffer`                |

### 9.3 Digit / symbol row (modalka)

| Key | Sends | | Key | Sends |
|-----|-------|-|-----|-------|
| `` ` `` | `C-`` ` `` | | `~` | `C-~` |
| `1`–`0` | `C-1`–`C-0` | | `!`–`)` | `C-!`–`C-)` |
| `-` | `M--` | | `_` | `C-_` |
| `=` | `M-=` | | `+` | `C-+` |
| `[` | `C-[` | | `{` | `C-{` |
| `]` | `C-]` | | `}` | `C-}` |
| `\` | `C-\` | | `|` | `C-|` |
| `;` | `C-;` | | `:` | `C-:` |
| `'` | `C-'` | | `"` | `C-"` |
| `,` | `C-,` | | `<` | `C-<` |
| `.` | `C-.` | | `>` | `C->` |
| `/` | `C-/` | | `?` | `C-?` |

### 9.4 Alphabet (modalka)

Lowercase (`c`/`x` reserved as prefix maps; `z` unused in Emacs):

| Key | Sends | | Key | Sends |
|-----|-------|-|-----|-------|
| `a` | `C-a` | | `n` | `C-n` |
| `b` | `M-b` | | `o` | `C-o` |
| `d` | `M-d` | | `p` | `C-p` |
| `e` | `C-e` | | `q` | `C-q` |
| `f` | `M-f` | | `r` | `C-r` |
| `g` | `C-g` | | `s` | `C-s` |
| `h` | `C-h` | | `t` | `C-t` |
| `i` | `C-i` | | `u` | `C-u` |
| `j` | `C-j` | | `v` | `C-v` |
| `k` | `C-k` | | `w` | `C-w` |
| `l` | `C-l` | | `y` | `C-y` |
| `m` | `C-m` | |     |       |

Shifted (`C`/`X` exception; `Z` unused):

| Key | Sends   | | Key | Sends   |
|-----|---------|-|-----|---------|
| `A` | `C-S-a` | | `N` | `C-S-n` |
| `B` | `C-S-b` | | `O` | `C-S-o` |
| `D` | `C-S-d` | | `P` | `C-S-p` |
| `E` | `C-S-e` | | `Q` | `C-S-q` |
| `F` | `C-S-f` | | `R` | `C-S-r` |
| `G` | `C-S-g` | | `S` | `C-S-s` |
| `H` | `C-S-h` | | `T` | `C-S-t` |
| `I` | `C-S-i` | | `U` | `C-S-u` |
| `J` | `C-S-j` | | `V` | `C-S-v` |
| `K` | `C-S-k` | | `W` | `C-S-w` |
| `L` | `C-S-l` | | `Y` | `C-S-y` |
| `M` | `C-S-m` | |     |         |

---

# Doom Emacs (non-evil) standard shortcuts

Doom's `+bindings` flag enables a leader-key scheme. For non-evil users the
**leader is `C-c`** and the **localleader is `C-c l`**. Submenus surface via
`which-key` (just pause after the leader to see options).

Source of truth: `~/.config/emacs/sources/doom+/modules/config/default/+emacs-bindings.el`.

Only the entries that apply to *your* enabled modules are shown here.

## 10. Leader `C-c` — top-level helpers

| Key | Command | Notes |
|---|---|---|
| `C-c e` | `+eval/line-or-region` | Eval current line or region |

## 11. Leader → `C-c c` — code

| Key | Command |
|---|---|
| `C-c c c` | `compile` |
| `C-c c C` | `recompile` |
| `C-c c d` | jump to definition |
| `C-c c D` | jump to references |
| `C-c c e` | eval buffer/region |
| `C-c c E` | eval & replace region |
| `C-c c f` | format buffer/region |
| `C-c c i` | find implementations |
| `C-c c k` | jump to documentation |
| `C-c c s` | send buffer/region to REPL |
| `C-c c t` | find type definition |
| `C-c c w` | delete trailing whitespace |
| `C-c c W` | delete trailing newlines |
| `C-c c x` | list errors (diagnostics) |

## 12. Leader → `C-c f` — file

| Key | Command |
|---|---|
| `C-c f f` | find file |
| `C-c f F` | find file under here |
| `C-c f d` | dired |
| `C-c f r` | recent files |
| `C-c f R` | recent project files |
| `C-c f p` | find file in private config (`~/.config/doom`) |
| `C-c f P` | browse private config |
| `C-c f e` | find file in `~/.config/emacs` |
| `C-c f E` | browse `~/.config/emacs` |
| `C-c f C` | copy this file |
| `C-c f m` | rename/move this file |
| `C-c f D` | delete this file |
| `C-c f y` | yank file path |
| `C-c f Y` | yank file path relative to project |
| `C-c f u` / `C-c f U` | sudo this file / sudo find file |
| `C-c f x` / `C-c f X` | toggle / switch to scratch buffer |
| `C-c f l` | locate file |

## 13. Leader → `C-c s` — search

| Key | Command |
|---|---|
| `C-c s .` | search project for symbol at point |
| `C-c s b` | search buffer (`consult-line`) |
| `C-c s B` | search across all open buffers |
| `C-c s d` | search current directory |
| `C-c s D` | search other directory |
| `C-c s e` | search `~/.config/emacs` |
| `C-c s p` | search project |
| `C-c s P` | search other project |
| `C-c s i` | jump to symbol (`imenu`) |
| `C-c s I` | jump to symbol across open buffers (`consult-imenu-multi`) |
| `C-c s l` | jump to visible link (`link-hint`) |
| `C-c s L` | jump to any link |
| `C-c s m` | jump to bookmark |
| `C-c s f` | locate file |
| `C-c s S` | search buffer for symbol at point |
| `C-c s o` / `C-c s O` | look up online / with prompt |
| `C-c s t` / `C-c s T` | dictionary / thesaurus |

## 14. Leader → `C-c i` — insert

| Key | Command |
|---|---|
| `C-c i f` / `C-c i F` | insert current file name / full path |
| `C-c i s` | insert snippet |
| `C-c i u` | insert unicode char |
| `C-c i y` | yank from clipboard ring |
| `C-c i e` | search/insert emoji |

## 15. Leader → `C-c n` — notes (org)

| Key | Command |
|---|---|
| `C-c n n` | org-capture |
| `C-c n N` | goto last capture |
| `C-c n a` | org-agenda |
| `C-c n t` | org todo list |
| `C-c n f` / `C-c n F` | find file in notes / browse notes |
| `C-c n s` / `C-c n S` | search notes / agenda headlines |
| `C-c n l` | org-store-link |
| `C-c n m` | tags search |
| `C-c n c` / `C-c n C` | toggle / cancel org-clock |
| `C-c n o` | goto active org-clock |
| `C-c n y` / `C-c n Y` | export to clipboard (plain / RTF) |
| `C-c n .` | search notes for symbol at point |
| `C-c n v` | view search |

## 16. Leader → `C-c o` — open

| Key | Command |
|---|---|
| `C-c o -` | `dired-jump` |
| `C-c o b` | browse this file in browser |
| `C-c o d` | start debugger |
| `C-c o f` | new frame |
| `C-c o r` / `C-c o R` | open REPL (other window / same window) |
| `C-c o p` | toggle treemacs project sidebar |
| `C-c o P` | treemacs find current file |
| `C-c o t` | toggle vterm popup |
| `C-c o T` | vterm here |

## 17. Leader → `C-c p` — project (projectile)

The full projectile prefix is **also** available at `C-c p` (without the leader prefix).

| Key | Command |
|---|---|
| `C-c p p` | switch project |
| `C-c p f` | find file in project |
| `C-c p d` | find directory |
| `C-c p b` | switch project buffer |
| `C-c p k` | kill project buffers |
| `C-c p s` | search project |
| `C-c p .` | search project for symbol at point |
| `C-c p F` | find file in other project |
| `C-c p !` | run command in project root |
| `C-c p &` | async run command in project root |
| `C-c p c` | projectile compile project |
| `C-c p x` / `C-c p X` | toggle / switch to project scratch buffer |

## 18. Leader → `C-c q` — quit / session

| Key | Command |
|---|---|
| `C-c q q` | save & quit Emacs |
| `C-c q Q` | quit Emacs without saving |
| `C-c q K` | kill Emacs (and daemon) |
| `C-c q r` | restart Emacs |
| `C-c q d` | restart server |
| `C-c q f` / `C-c q F` | delete frame / kill all buffers |
| `C-c q s` / `C-c q l` | quicksave / quickload session |
| `C-c q S` / `C-c q L` | save / load session to file |

## 19. Leader → `C-c t` — toggle

| Key | Command |
|---|---|
| `C-c t b` | doom big-font mode |
| `C-c t c` | fill-column indicator |
| `C-c t f` | flymake / flycheck |
| `C-c t F` | toggle frame fullscreen |
| `C-c t I` | toggle indent style (tabs/spaces) |
| `C-c t l` | toggle line numbers |
| `C-c t r` | read-only mode |
| `C-c t v` | visible mode |
| `C-c t w` | soft line wrapping |

## 20. Leader → `C-c v` — versioning (magit)

| Key | Command |
|---|---|
| `C-c v g` / `C-c v G` | magit status / status here |
| `C-c v /` | magit dispatch |
| `C-c v .` | magit file dispatch |
| `C-c v '` | forge dispatch |
| `C-c v B` | magit blame |
| `C-c v C` | magit clone |
| `C-c v F` | magit fetch |
| `C-c v L` | magit log for this file |
| `C-c v S` / `C-c v U` | git stage / unstage file |
| `C-c v R` | vc-revert file |
| `C-c v r` | revert hunk (vc-gutter) |
| `C-c v s` | stage hunk (vc-gutter) |
| `C-c v t` | git time machine |
| `C-c v n` / `C-c v p` | next / previous hunk |
| `C-c v y` / `C-c v Y` | kill link to remote / homepage |
| `C-c v f f` / `c` / `g` | magit find file / commit / gitconfig |
| `C-c v o .` | browse file/region in browser |
| `C-c v o h` | browse homepage |
| `C-c v l r` / `l s` | list repositories / submodules |
| `C-c v c r` / `c c` / `c f` | init repo / commit / fixup |

## 21. Leader → `C-c w` — workspaces / windows

| Key | Command |
|---|---|
| `C-c w d` | display workspaces |
| `C-c w c` / `C-c w C` | new / named workspace |
| `C-c w r` | rename workspace |
| `C-c w k` / `C-c w K` | delete / delete-saved workspace |
| `C-c w n` / `C-c w p` | switch right / left |
| `C-c w o` | switch to other |
| `C-c w w` | switch to (interactive) |
| `C-c w 1`–`9`, `0` | switch to workspace N (0 = last) |
| `C-c w s` / `C-c w S` | save / save (named) session |
| `C-c w l` / `C-c w L` | load / load-autosaved session |
| `C-c w a` | autosave session |
| `C-c w u` / `C-c w U` | winner undo / redo (window config) |

## 22. Leader → `C-c m` — multiple cursors

| Key | Command |
|---|---|
| `C-c m l` | edit lines |
| `C-c m n` / `C-c m p` | mark next / previous like this |
| `C-c m N` / `C-c m P` | unmark next / previous |
| `C-c m t` | mark all like this |
| `C-c m m` | mark all DWIM |
| `C-c m a` / `C-c m e` | edit beginnings / ends of lines |
| `C-c m s` | mark sgml tag pair |
| `C-c m d` | mark all like this in defun |
| `C-c m <mouse-1>` | add cursor with mouse click |

## 23. Leader → `C-c &` — snippets

| Key | Command |
|---|---|
| `C-c & n` | new snippet |
| `C-c & i` | insert snippet |
| `C-c & /` | find/visit snippet file |
| `C-c & r` | reload snippets |
| `C-c & c` / `C-c & e` | create / expand temp template (auto-yasnippet) |

## 24. Global non-leader Doom shortcuts

| Key | Command |
|---|---|
| `C-'` | `imenu` |
| `C-=` | expand-region (Doom default — your migration also binds this) |
| `C-S-r` | vertico repeat last search |
| `C-x b` | switch workspace buffer (persp-aware) |
| `C-x B` | switch any buffer |
| `C-x 4 b` / `C-x 4 B` | switch buffer in other window (workspace / any) |
| `C-x C-b` | ibuffer |
| `C-x K` | kill this buffer in all windows |
| `C-x p` | popup: other |
| `` C-` `` | popup: toggle |
| `C-~` | popup: raise |
| `<f9>` | treemacs toggle |
| `C-<f9>` | treemacs find this file |

### smartparens (active in lisp/clojure/elisp buffers)

| Key | Command |
|---|---|
| `C-M-a` / `C-M-e` | beginning / end of sexp |
| `C-M-f` / `C-M-b` | forward / backward sexp |
| `C-M-n` / `C-M-p` | next / previous sexp |
| `C-M-u` / `C-M-d` | up / down sexp |
| `C-M-k` | kill sexp |
| `C-M-t` | transpose sexp |
| `C-M-<backspace>` | splice sexp |

### corfu (in-buffer completion popup)

| Key | Command |
|---|---|
| `TAB` | accept / cycle |
| `C-n` / `C-p` | next / previous candidate |
| `C-g` | dismiss |
| `M-h` | toggle docs panel |
| `M-SPC` | insert separator (for orderless multi-word filtering) |

### vertico (minibuffer completion)

| Key | Command |
|---|---|
| `↑` / `↓` or `C-p` / `C-n` | move selection |
| `RET` | submit selection |
| `TAB` | insert candidate |
| `C-S-r` | repeat last `vertico` action |
| `M-RET` | submit input as-is (without completion) |

## 25. Leader → `C-c C-f` — folding

| Key | Command |
|---|---|
| `C-c C-f C-f` | toggle fold at point |
| `C-c C-f C-u` | open fold |
| `C-c C-f C-d` | delete fold |
| `C-c C-f C-a C-f` | close all folds |
| `C-c C-f C-a C-u` | open all folds |
| `C-c C-f C-a C-d` | delete all folds |

---

# CIDER (Clojure REPL)

Active in `clojure-mode`, `cider-mode`, and `cider-repl-mode` buffers.
After `cider-jack-in`, eval bindings light up in your `.clj` files.

## 26. Connection / project

| Key | Command |
|---|---|
| `C-c M-j` | `cider-jack-in` (start a REPL for this project) |
| `C-c M-J` | `cider-jack-in-cljs` (or `cljs+clj`) |
| `C-c M-c` | `cider-connect-clj` (attach to running REPL) |
| `C-c M-C` | `cider-connect-cljs` |
| `C-c C-z` | jump to REPL ↔ jump back to source |
| `C-c C-q` | quit / disconnect REPL |
| `C-c M-r` | reconnect REPL |

## 27. Evaluation (from a `.clj` buffer)

| Key | Command |
|---|---|
| `C-x C-e` | eval last sexp before point |
| `C-c C-c` | eval top-level defun at point |
| `C-c C-v r` | eval region |
| `C-c C-k` | eval whole buffer |
| `C-c C-p` | eval last sexp + pretty-print result in popup |
| `C-c C-n` | (your override) eval last sexp + insert as `;; =>` comment |
| `C-M-x` | eval defun at point (Emacs convention) |
| `C-c M-e` | eval last sexp & jump to REPL with form pasted |
| `C-c M-p` | copy last sexp to REPL prompt (no eval) |
| `C-c C-v ;` | toggle eval-overlay display |
| `C-c C-u` | undefine var at point |

`+overlay` (your `:tools eval +overlay`) shows results inline at end of line.

## 28. REPL interaction (in `*cider-repl*`)

| Key | Command |
|---|---|
| `M-RET` / `C-<return>` | submit current input *(your migration)* |
| `RET` | newline + indent *(your migration)* |
| `M-p` / `M-n` | previous / next REPL input from history |
| `C-c M-o` | clear REPL output |
| `C-c C-o` | clear last REPL output |
| `C-c C-u` | clear current input |
| `C-c C-,` | interrupt running eval |
| `C-c M-n n` | set REPL namespace |
| `,` | dispatch transient menu (sesman) |

## 29. Navigation

| Key | Command |
|---|---|
| `M-.` | jump to definition of var at point |
| `M-,` | jump back to where you were |
| `M-TAB` | complete symbol at point |
| `C-c C-d C-d` | describe symbol at point |
| `C-c C-d C-a` | apropos |
| `C-c C-d C-f` | find docstring source |
| `C-c C-d C-j` | javadoc lookup |
| `C-c C-d C-r` | doc for resolved symbol |

## 30. Inspector & debugger

| Key | Command |
|---|---|
| `C-c M-i` | inspect last result |
| `C-c C-:` | inspect value at point |
| `C-u C-M-x` | instrument defun for debugger |

## 31. Tests

| Key | Command |
|---|---|
| `C-c C-t t` | run test at point |
| `C-c C-t n` | run tests in current namespace |
| `C-c C-t l` | run all loaded tests |
| `C-c C-t p` | run all project tests |
| `C-c C-t r` | re-run failures/errors |
| `C-c C-t b` | show test report buffer |

In `*cider-test-report*`: `M-p`/`M-n` jump between failures, `RET` jumps to assertion, `t` re-runs that test.

## 32. clj-refactor (`C-c C-m` prefix — from your migration)

Common ones (full list via `M-x cljr-describe-refactoring`):

| Key | Refactoring |
|---|---|
| `C-c C-m a m` | add missing libspec |
| `C-c C-m a i` | add import to ns |
| `C-c C-m c n` | clean ns |
| `C-c C-m e f` | extract function |
| `C-c C-m r s` | rename symbol |
| `C-c C-m t f` | thread first |
| `C-c C-m u w` | unwind thread |
| `C-c C-m i l` | introduce let |
| `C-c C-m e l` | expand let |

## 33. Misc CIDER

| Key | Command |
|---|---|
| `C-c C-x` | reload project (refresh changed namespaces) |
| `C-c M-d` | display current connection info |
| `C-c M-s` | select default connection |
| `C-c C-=` | classpath browser |
| `C-c M-f` | format buffer / region with CIDER |

---

## Intentionally not migrated

- **`C-c C-b` → `projectile-compile-project`** — dropped to avoid shadowing
  mode-local bindings (e.g. `markdown-mode` bold). Use
  `M-x projectile-compile-project` or Doom's projectile prefix instead.
- **key-chord block** in `personal-keybindings.el` — entirely commented out in
  the source; not carried over.
- **term-mode paste keys** (`C-y` / `s-v` → `term-paste`) — superseded by
  vterm, which handles paste natively.
- **`personal-helm.el`** — body commented out in source.
- **`personal-smart-parens.el`** — body commented out in source.
- **`personal-grep.el`** — only `require`s the package, no bindings.
- **`personal-editor.el`** — global settings (tab-width, lockfiles, tldr), no
  bindings. *Exception:* `xterm-mouse-mode` was migrated to enable terminal
  mouse support.
- **`personal-ui.el`** — colors/frame-title/fringe/cursor; Doom theme owns
  these now.
- **`personal-linum.el`** — Doom handles line numbers via
  `display-line-numbers-type`.
- **`personal-smart-mode-line.el`** — replaced by `doom-modeline`.
- **`personal-drawer.el`** — `project-persist-drawer` had no key bindings.
  Functional replacement is Doom's `:ui treemacs` (see §6a above).
- **`personal-projectile.el`** — settings only (caching, ignored files), no
  bindings.
- **`personal-magit.el`** — settings/advice only; bindings live in
  `personal-keybindings.el` and were migrated above.
- **`personal-perspective.el`** — perspective package itself dropped in favor
  of Doom `:ui workspaces`; only the `M-q` binding survives, remapped to
  `+workspace/switch-right`.
- **`custom.el`, `prelude-modules.el`, `personal/preload/personal-preload.el`**
  — prelude-specific bootstrap, not applicable to Doom.
