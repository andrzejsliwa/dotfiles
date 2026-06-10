;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; Place your private configuration here! Remember, you do not need to run 'doom
;; sync' after modifying this file!


;; Some functionality uses this to identify you, e.g. GPG configuration, email
;; clients, file templates and snippets. It is optional.
;; (setq user-full-name "John Doe"
;;       user-mail-address "john@doe.com")

;; Doom exposes five (optional) variables for controlling fonts in Doom:
;;
;; - `doom-font' -- the primary font to use
;; - `doom-variable-pitch-font' -- a non-monospace font (where applicable)
;; - `doom-big-font' -- used for `doom-big-font-mode'; use this for
;;   presentations or streaming.
;; - `doom-symbol-font' -- for symbols
;; - `doom-serif-font' -- for the `fixed-pitch-serif' face
;;
;; See 'C-h v doom-font' for documentation and more examples of what they
;; accept. For example:
;;
;;(setq doom-font (font-spec :family "Fira Code" :size 12 :weight 'semi-light)
;;      doom-variable-pitch-font (font-spec :family "Fira Sans" :size 13))
;;
;; If you or Emacs can't find your font, use 'M-x describe-font' to look them
;; up, `M-x eval-region' to execute elisp code, and 'M-x doom/reload-font' to
;; refresh your font settings. If Emacs still can't find your font, it likely
;; wasn't installed correctly. Font issues are rarely Doom issues!

;; There are two ways to load a theme. Both assume the theme is installed and
;; available. You can either set `doom-theme' or manually load a theme with the
;; `load-theme' function. This is the default:
(setq catppuccin-flavor 'macchiato)  ;; 'latte, 'frappe, 'macchiato, or 'mocha
(setq doom-theme 'doom-tokyo-night)

;;(use-package! rainbow-delimiters
;;  :hook (prog-mode . rainbow-delimiters-mode))

(after! doom-modeline
  (setq doom-modeline-icon t
        doom-modeline-unicode-fallback t))

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type t)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
(setq org-directory "~/org/")


;; Whenever you reconfigure a package, make sure to wrap your config in an
;; `with-eval-after-load' block, otherwise Doom's defaults may override your
;; settings. E.g.
;;
;;   (with-eval-after-load 'PACKAGE
;;     (setq x y))
;;
;; The exceptions to this rule:
;;
;;   - Setting file/directory variables (like `org-directory')
;;   - Setting variables which explicitly tell you to set them before their
;;     package is loaded (see 'C-h v VARIABLE' to look them up).
;;   - Setting doom variables (which start with 'doom-' or '+').
;;
;; Here are some additional functions/macros that will help you configure Doom.
;;
;; - `load!' for loading external *.el files relative to this one
;; - `add-load-path!' for adding directories to the `load-path', relative to
;;   this file. Emacs searches the `load-path' when you load packages with
;;   `require' or `use-package'.
;; - `map!' for binding new keys
;;
;; To get information about any of these functions/macros, move the cursor over
;; the highlighted symbol at press 'K' (non-evil users must press 'C-c c k').
;; This will open documentation for it, including demos of how they are used.
;; Alternatively, use `C-h o' to look up a symbol (functions, variables, faces,
;; etc).
;;
;; You can also try 'gd' (or 'C-c c d') to jump to their definition and see how
;; they are implemented.


;; ---------------------------------------------------------------------------
;; Migrated from ~/.emacs.d.prelude/personal
;; See KEYBINDINGS.md for the cheat-sheet source-of-truth.
;; ---------------------------------------------------------------------------

;; Mouse support in terminal Emacs (from personal-editor.el).
(xterm-mouse-mode 1)

;; Helper functions (from personal-core.el) — only the ones a keybinding uses.
(defun personal-kill-region-or-backward-kill-word (&optional arg region)
  "`kill-region' if the region is active, otherwise `backward-kill-word'."
  (interactive
   (list (prefix-numeric-value current-prefix-arg) (use-region-p)))
  (if region
      (kill-region (region-beginning) (region-end))
    (backward-kill-word arg)))

(defun personal-split-window-vertically-and-other-window ()
  "Split window vertically and move into the new window."
  (interactive)
  (split-window-vertically)
  (other-window 1))

(defun personal-split-window-horizontally-and-other-window ()
  "Split window horizontally and move into the new window."
  (interactive)
  (split-window-horizontally)
  (other-window 1))

;; Global keybindings (from personal-keybindings.el + multi-cursors + multiterm
;; + perspective + zoom-window).
(map! "C-x 2"        #'personal-split-window-vertically-and-other-window
      "C-x 3"        #'personal-split-window-horizontally-and-other-window
      "C-x 4"        #'balance-windows
      "C-x 5"        #'transpose-frame
      "C-q"          #'bury-buffer
      "C-c G"        #'magit-file-dispatch
      "C-c M-g"      #'magit-dispatch
      "M-="          #'er/expand-region
      "M--"          #'er/contract-region
      "C-w"          #'personal-kill-region-or-backward-kill-word
      "M-i"          #'crux-cleanup-buffer-or-region
      "M-p"          #'backward-paragraph
      "M-n"          #'forward-paragraph
      "M-o"          #'other-window
      "C-x m"        #'browse-url-at-point
      "M-m"          #'+vterm/here
      "s-m"          #'+vterm/here
      "<s-return>"   #'toggle-frame-fullscreen
      "C-="          #'doom/increase-font-size
      "C--"          #'doom/decrease-font-size
      "M-q"          #'+workspace/switch-right
      "C-x C-z"      #'zoom-window-zoom
      "C-S-c C-S-c"  #'mc/edit-lines
      "C->"          #'mc/mark-next-like-this
      "C-<"          #'mc/mark-previous-like-this
      "C-c C-<"      #'mc/mark-all-like-this)

;; dired (from personal-dired.el)
(after! dired
  (require 'dired-x)

  (setq dired-dwim-target t
        dired-recursive-deletes 'always
        dired-recursive-copies 'always
        dired-listing-switches "-aBhl --group-directories-first")

  (setq-default dired-omit-extensions
                '(".pyc" ".beam" ".class" ".o" "~" ".dvi" ".aux" ".elc" ".iml"))

  ;; Reuse current buffer with `a' on a directory.
  (put 'dired-find-alternate-file 'disabled nil)

  (add-hook 'dired-mode-hook #'dired-hide-details-mode)
  (add-hook 'dired-mode-hook (lambda () (dired-omit-mode 1)))

  ;; macOS only: prefer coreutils' gls so listing flags above work
  ;; (brew install coreutils).
  (when (eq system-type 'darwin)
    (let ((gls (executable-find "gls")))
      (when gls
        (require 'ls-lisp)
        (setq ls-lisp-use-insert-directory-program t
              insert-directory-program gls))))

  ;; Refresh dired after operations that change the listing.
  (defun personal-dired-revert (&rest _)
    "Revert the current Dired buffer; used as :after advice."
    (revert-buffer))
  (dolist (fn '(dired-do-rename
                dired-do-copy
                dired-create-directory
                wdired-abort-changes))
    (advice-add fn :after #'personal-dired-revert))

  (map! :map dired-mode-map "C-l" #'dired-up-directory))

;; Doom layers dirvish on top of dired (via `dirvish-override-dired-mode'), and
;; dirvish's own `dirvish-hide-details' defaults to only hide details in
;; dirvish/dirvish-side sessions — so it ignores `dired-hide-details-mode' in
;; regular dired buffers. Force it on for every session type.
(after! dirvish
  (setq dirvish-hide-details t
        dirvish-hide-cursor t))

;; clojure / cider / clj-refactor (from personal-clojure.el)
;; RET inserts a newline; submit with M-RET (Alt+Enter — works in both
;; terminal and GUI) or C-RET (GUI Emacs only — most terminals can't send
;; the control-modified function key). Both character and function-key
;; forms are bound to cover terminal vs GUI key encoding.
(after! cider
  (map! :map cider-repl-mode-map
        "RET"        #'cider-repl-newline-and-indent
        "M-RET"      #'cider-repl-return
        "M-<return>" #'cider-repl-return
        "C-<return>" #'cider-repl-return))

(after! clojure-mode
  (map! :map clojure-mode-map
        "C-c C-n" #'cider-pprint-eval-last-sexp-to-comment))

(use-package! clj-refactor
  :after clojure-mode
  :hook (clojure-mode . clj-refactor-mode)
  :config
  (setq cljr-warn-on-eval nil)
  (cljr-add-keybindings-with-prefix "C-c C-m"))

;; ---------------------------------------------------------------------------
;; Claude / Anthropic integration
;; ---------------------------------------------------------------------------

;; Claude Code — agentic CLI in a vterm buffer, with an MCP bridge that lets
;; Claude use Emacs itself (project.el, xref/LSP, imenu, tree-sitter) and review
;; diffs inside Emacs. Needs the `claude' CLI on PATH.
;;
;; In non-evil Doom, `C-c' is the leader, so a bare `C-c a' collides with the
;; leader's app menu. Bind via the leader instead — this lands at `C-c o c'
;; ("open" prefix), next to gptel's `C-c o l' menu, and shows up in which-key.
(use-package! claude-code-ide
  :defer t
  :init
  (map! :leader (:prefix "o" :desc "Claude Code" "c" #'claude-code-ide-menu))
  :config
  (setq claude-code-ide-terminal-backend 'vterm)
  ;; Expose xref/imenu/project/tree-sitter to Claude as MCP tools.
  (claude-code-ide-emacs-tools-setup))

;; gptel itself (package, popup rules, and the `C-c o l …' leader menu) comes
;; from Doom's `:tools llm' module. Here we only point it at Claude as the
;; default backend.
;;
;; Key: $ANTHROPIC_API_KEY is a 1Password reference (op://…), so resolve it with
;; `op read' at call time. If the env var is already a plain key (e.g. the
;; session was launched under `op run'), use it as-is. Resolved lazily so a
;; missing/locked op vault never blocks startup.
;; The 1Password CLI binary. On WSL the working CLI is the *Windows* one
;; (`op.exe', backed by the desktop app's integration) — the bash `op' is an
;; alias for it, but `call-process' ignores shell aliases, and the bare Linux
;; `op' has no account configured. Prefer `op.exe' when present, else `op'
;; (macOS/Linux). Requires Emacs' `exec-path' to include the Windows paths,
;; which it does when Emacs is launched from the shell.
(defvar personal-op-executable
  (or (executable-find "op.exe") (executable-find "op"))
  "Path to the 1Password CLI used to resolve `op://' secrets.")

(defvar personal--anthropic-api-key-cache nil
  "Cached resolved Anthropic API key, so we don't re-run `op read' each call.")

(defun personal-anthropic-api-key ()
  "Return the Anthropic API key, resolving an `op://' reference via 1Password.
A successful result is cached for the session; on failure it returns nil and
retries next call (so signing into `op' later needs no Emacs restart)."
  (or personal--anthropic-api-key-cache
      (let ((v (getenv "ANTHROPIC_API_KEY")))
        (setq personal--anthropic-api-key-cache
              (cond
               ((null v) nil)
               ((string-prefix-p "op://" v)
                (if (not personal-op-executable)
                    (progn (message "gptel: no 1Password CLI (op/op.exe) found on exec-path") nil)
                  (with-temp-buffer
                    (if (zerop (call-process personal-op-executable nil t nil "read" v))
                        (string-trim (buffer-string))
                      (message "gptel: `op read' failed — is the 1Password app/CLI signed in?")
                      nil))))
               (t v))))))

(after! gptel
  (setq gptel-model 'claude-opus-4-8
        gptel-backend (gptel-make-anthropic "Claude"
                        :stream t
                        :key #'personal-anthropic-api-key)))

;; Modalka modal layer (from personal-modalka.el) — full port.
;; Temporarily disabled: remove `:disabled t' to re-enable.
(use-package! modalka
  :disabled t
  :init
  (global-set-key (kbd "<escape>") #'modalka-mode)
  :config
  (modalka-global-mode -1)

  (dolist (m '(magit-status-mode
               magit-popup-mode
               text-mode
               term-mode
               undo-tree-visualizer-mode
               comint-mode
               shell-mode
               compilation-mode
               help-mode
               calc-mode
               slime-repl-mode
               cider-repl-mode))
    (add-to-list 'modalka-excluded-modes m))

  (add-hook 'modalka-mode-hook
            (lambda ()
              (set-face-background 'mode-line
                                   (if modalka-mode "#562aa6" nil))))

  (setq-default cursor-type '(bar . 1))
  (setq modalka-cursor-type 'box)

  ;; Nested prefix maps — `c' → C-c, `x' → C-x.
  (define-key modalka-mode-map (kbd "c") mode-specific-map)
  (define-key modalka-mode-map (kbd "x") ctl-x-map)

  (modalka-define-kbd "SPC" "C-SPC")
  (modalka-define-kbd "cb" "C-c p b")
  (modalka-define-kbd "cd" "C-c p d")
  (modalka-define-kbd "cf" "C-c p f")
  (modalka-define-kbd "ck" "C-c p k")
  (modalka-define-kbd "cj" "C-c M-j")
  (modalka-define-kbd "cp" "C-c p p")
  (modalka-define-kbd "rm" "C-x r m")
  (modalka-define-kbd "rb" "C-x r b")
  (modalka-define-kbd "xs" "C-x C-s")

  ;; First row.
  (modalka-define-kbd "`" "C-`")
  (modalka-define-kbd "1" "C-1")
  (modalka-define-kbd "2" "C-2")
  (modalka-define-kbd "3" "C-3")
  (modalka-define-kbd "4" "C-4")
  (modalka-define-kbd "5" "C-5")
  (modalka-define-kbd "6" "C-6")
  (modalka-define-kbd "7" "C-7")
  (modalka-define-kbd "8" "C-8")
  (modalka-define-kbd "9" "C-9")
  (modalka-define-kbd "0" "C-0")
  (modalka-define-kbd "-" "M--")
  (modalka-define-kbd "=" "M-=")

  ;; First row shifted.
  (modalka-define-kbd "~" "C-~")
  (modalka-define-kbd "!" "C-!")
  (modalka-define-kbd "@" "C-@")
  (modalka-define-kbd "#" "C-#")
  (modalka-define-kbd "$" "C-$")
  (modalka-define-kbd "%" "C-%")
  (modalka-define-kbd "^" "C-^")
  (modalka-define-kbd "&" "C-&")
  (modalka-define-kbd "*" "C-*")
  (modalka-define-kbd "(" "C-(")
  (modalka-define-kbd ")" "C-)")
  (modalka-define-kbd "_" "C-_")
  (modalka-define-kbd "+" "C-+")

  ;; Second row.
  (modalka-define-kbd "[" "C-[")
  (modalka-define-kbd "]" "C-]")
  (modalka-define-kbd "\\" "C-\\")

  ;; Second row shifted.
  (modalka-define-kbd "{" "C-{")
  (modalka-define-kbd "}" "C-}")
  (modalka-define-kbd "|" "C-|")

  ;; Third row.
  (modalka-define-kbd ";" "C-;")
  (modalka-define-kbd "'" "C-'")

  ;; Third row shifted.
  (modalka-define-kbd ":" "C-:")
  (modalka-define-kbd "\"" "C-\"")

  ;; Fourth row.
  (modalka-define-kbd "," "C-,")
  (modalka-define-kbd "." "C-.")
  (modalka-define-kbd "/" "C-/")

  ;; Fourth row shifted.
  (modalka-define-kbd "<" "C-<")
  (modalka-define-kbd ">" "C->")
  (modalka-define-kbd "?" "C-?")

  ;; Alphabet (lowercase). `c'/`x' are prefix maps above; `z' unused in Emacs.
  (modalka-define-kbd "a" "C-a")
  (modalka-define-kbd "b" "M-b")
  (modalka-define-kbd "d" "M-d")
  (modalka-define-kbd "e" "C-e")
  (modalka-define-kbd "f" "M-f")
  (modalka-define-kbd "g" "C-g")
  (modalka-define-kbd "h" "C-h")
  (modalka-define-kbd "i" "C-i")
  (modalka-define-kbd "j" "C-j")
  (modalka-define-kbd "k" "C-k")
  (modalka-define-kbd "l" "C-l")
  (modalka-define-kbd "m" "C-m")
  (modalka-define-kbd "n" "C-n")
  (modalka-define-kbd "o" "C-o")
  (modalka-define-kbd "p" "C-p")
  (modalka-define-kbd "q" "C-q")
  (modalka-define-kbd "r" "C-r")
  (modalka-define-kbd "s" "C-s")
  (modalka-define-kbd "t" "C-t")
  (modalka-define-kbd "u" "C-u")
  (modalka-define-kbd "v" "C-v")
  (modalka-define-kbd "w" "C-w")
  (modalka-define-kbd "y" "C-y")

  ;; Alphabet (shifted). `C'/`X' exception; `Z' unused in Emacs.
  (modalka-define-kbd "A" "C-S-a")
  (modalka-define-kbd "B" "C-S-b")
  (modalka-define-kbd "D" "C-S-d")
  (modalka-define-kbd "E" "C-S-e")
  (modalka-define-kbd "F" "C-S-f")
  (modalka-define-kbd "G" "C-S-g")
  (modalka-define-kbd "H" "C-S-h")
  (modalka-define-kbd "I" "C-S-i")
  (modalka-define-kbd "J" "C-S-j")
  (modalka-define-kbd "K" "C-S-k")
  (modalka-define-kbd "L" "C-S-l")
  (modalka-define-kbd "M" "C-S-m")
  (modalka-define-kbd "N" "C-S-n")
  (modalka-define-kbd "O" "C-S-o")
  (modalka-define-kbd "P" "C-S-p")
  (modalka-define-kbd "Q" "C-S-q")
  (modalka-define-kbd "R" "C-S-r")
  (modalka-define-kbd "S" "C-S-s")
  (modalka-define-kbd "T" "C-S-t")
  (modalka-define-kbd "U" "C-S-u")
  (modalka-define-kbd "V" "C-S-v")
  (modalka-define-kbd "W" "C-S-w")
  (modalka-define-kbd "Y" "C-S-y"))

;;(setq cider-use-overlays t)
;;(setq cider-result-overlay-position 'at-point)
;;(setq cider-eval-result-prefix "--> ")
;;(setq cider-eval-result-duration nil)
