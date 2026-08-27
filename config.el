;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; KEYMAPS
(map! :n "C-SPC" 'harpoon-quick-menu-hydra)
(map! :n "C-s" 'harpoon-add-file)

;; And the vanilla commands
(map! :leader "j c" 'harpoon-clear)
;; this opens a harpoon buffer (like the old leader-p)
(map! :leader "j f" 'harpoon-toggle-file)
(map! :leader "1" 'harpoon-go-to-1)
(map! :leader "2" 'harpoon-go-to-2)
(map! :leader "3" 'harpoon-go-to-3)
(map! :leader "4" 'harpoon-go-to-4)
(map! :leader "5" 'harpoon-go-to-5)
(map! :leader "6" 'harpoon-go-to-6)
(map! :leader "7" 'harpoon-go-to-7)
(map! :leader "8" 'harpoon-go-to-8)
(map! :leader "9" 'harpoon-go-to-9)

(after! tsx-ts-mode
  ;; (setq typescript-indent-level 2)
  (font-lock-add-keywords
   'tsx-ts-mode
   '(("[][<>(){}]" 0 'font-lock-bracket-face prepend)
     ("[?,;:.]"  0 'font-lock-delimiter-face prepend))))

(after! typescript-ts-mode
  ;; (setq typescript-indent-level 2)
  (font-lock-add-keywords
   'typescript-ts-mode
   '(("[][<>(){}]" 0 'font-lock-bracket-face prepend)
     ("[?,;:.]"  0 'font-lock-delimiter-face prepend))))

;; notably NOT `(after! js-ts-mode)'
(after! js
  (setq js-indent-level 2)
  ;; (setq js-ts-indent-level 2)
  ;; (setq javascript-indent-level 2)
  (font-lock-add-keywords
   'js-ts-mode
   '(("[][<>(){}]" 0 'font-lock-bracket-face prepend)
     ("[?,;:.]"    0 'font-lock-delimiter-face prepend))))


(use-package! vite-test-mode
  :commands (vite-test-mode
             vite-test-run
             vite-test-run-all-tests
             vite-test-run-at-point
             vite-test-rerun-test)
  :hook ((js-mode js-ts-mode typescript-mode typescript-ts-mode tsx-ts-mode) . vite-test-mode))

(use-package! cider)

;; Prefer zprint over Doom's default cljfmt/LSP formatters for Clojure buffers.
(after! apheleia
  (set-formatter! 'zprint '("zprint")
    :modes '(clojure-mode
             clojurec-mode
             clojurescript-mode
             clojure-ts-mode
             clojure-ts-clojurec-mode
             clojure-ts-clojurescript-mode)))

(defun tommi/use-zprint-for-clojure-h ()
  (setq-local +format-with 'zprint))

(add-hook! '(clojure-mode-local-vars-hook
             clojurec-mode-local-vars-hook
             clojurescript-mode-local-vars-hook
             clojure-ts-mode-local-vars-hook
             clojure-ts-clojurec-mode-local-vars-hook
             clojure-ts-clojurescript-mode-local-vars-hook)
           #'tommi/use-zprint-for-clojure-h)

;; enables reader macro hashp (#p) that prints the form it wraps
(after! cider
  (setq cider-repl-init-code
        '("((requiring-resolve 'hashp.install/install!))")))
;; enables using cider for test running (includes the deps the TEST/DEV aliases have)
(setq cider-clojure-cli-aliases ":dev:test")

;;; THEMING
;; TRANSPARENCY FOR WHOLE FRAME
;; (set-frame-parameter nil 'alpha-background 85)
;; (add-to-list 'default-frame-alist '(alpha-background . 85))
(set-frame-parameter (selected-frame) 'alpha '(95 . 95))
(add-to-list 'default-frame-alist '(alpha . (95 . 95)))

;; some custom configurations to alabaster theme:
(setq treesit-font-lock-level 4)
(setq doom-theme 'alabaster-dark)

(defconst my-alabaster-bg-popup-light "#f0eee8")
(defconst my-alabaster-border-light "#d4d0c6")
(defconst my-alabaster-dim-light "#9a958b")
(defconst my-alabaster-string-light "#448c27")
(defconst my-alabaster-string-bg-light "#eef7e9")
(defconst my-alabaster-comment-light "#7a6400")
(defconst my-alabaster-comment-bg-light "#fbf3cf")

(defconst my-alabaster-bg-popup-dark "#26343a")
(defconst my-alabaster-border-dark "#3d4f57")
(defconst my-alabaster-dim-dark "#5c5c5c")
(defconst my-alabaster-string-dark "#95cb82")
(defconst my-alabaster-string-bg-dark "#1d292b")
(defconst my-alabaster-comment-dark "#dfdf8e")
(defconst my-alabaster-comment-bg-dark "#2b2a1d")

(custom-theme-set-faces! 'alabaster
  `(line-number
    :foreground "#3d3d3d"
    :background "unspecified-bg")

  `(font-lock-string-face
    :foreground ,my-alabaster-string-light
    :background ,my-alabaster-string-bg-light)

  `(font-lock-comment-face
    :foreground ,my-alabaster-comment-light
    :background ,my-alabaster-comment-bg-light)
  `(font-lock-comment-delimiter-face
    :foreground ,my-alabaster-comment-light
    :background ,my-alabaster-comment-bg-light)
  `(font-lock-doc-face
    :foreground ,my-alabaster-comment-light
    :background ,my-alabaster-comment-bg-light)

  `(font-lock-punctuation-face
    :foreground ,my-alabaster-dim-light)
  `(font-lock-delimiter-face
    :foreground ,my-alabaster-dim-light)
  `(font-lock-bracket-face
    :foreground ,my-alabaster-dim-light)

  `(whitespace-space
    :foreground "#2e3a3c"
    :background "unspecified-bg")
  `(whitespace-tab
    :foreground "#2e3a3c"
    :background "unspecified-bg")
  `(whitespace-newline
    :foreground "#2e3a3c"
    :background "unspecified-bg")

  `(tooltip
    :foreground "#cecece"
    :background ,my-alabaster-bg-popup-light)

  `(corfu-default
    :foreground "#cecece"
    :background ,my-alabaster-bg-popup-light)
  `(corfu-current
    :foreground "#cecece"
    :background "#34474f")
  `(corfu-border
    :background ,my-alabaster-border-light))

(custom-theme-set-faces! 'alabaster-dark
  ;; These are for transparency
  ;; `(default
  ;;   :background "unspecified-bg")
  ;; `(fringe
  ;;   :background "unspecified-bg")

  `(line-number
    :foreground "#3d3d3d"
    :background "unspecified-bg")

  `(font-lock-string-face
    :foreground ,my-alabaster-string-dark
    :background ,my-alabaster-string-bg-dark)

  `(font-lock-comment-face
    :foreground ,my-alabaster-comment-dark
    :background ,my-alabaster-comment-bg-dark)
  `(font-lock-comment-delimiter-face
    :foreground ,my-alabaster-comment-dark
    :background ,my-alabaster-comment-bg-dark)
  `(font-lock-doc-face
    :foreground ,my-alabaster-comment-dark
    :background ,my-alabaster-comment-bg-dark)

  `(font-lock-punctuation-face
    :foreground ,my-alabaster-dim-dark)
  `(font-lock-delimiter-face
    :foreground ,my-alabaster-dim-dark)
  `(font-lock-bracket-face
    :foreground ,my-alabaster-dim-dark)

  `(whitespace-space
    :foreground "#2e3a3c"
    :background "unspecified-bg")
  `(whitespace-tab
    :foreground "#2e3a3c"
    :background "unspecified-bg")
  `(whitespace-newline
    :foreground "#2e3a3c"
    :background "unspecified-bg")

  `(tooltip
    :foreground "#cecece"
    :background ,my-alabaster-bg-popup-dark)

  `(corfu-default
    :foreground "#cecece"
    :background ,my-alabaster-bg-popup-dark)
  `(corfu-current
    :foreground "#cecece"
    :background "#34474f")
  `(corfu-border
    :background ,my-alabaster-border-dark))
;; (load-theme 'alabaster)
;; (setq doom-font "ZedMono Nerd Font Mono")
(setq doom-font (font-spec :family "ZedMono Nerd Font Mono" :size 26))

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type t)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
(setq org-directory "~/org/")

;; Have lsp auto guess the root, no prompting per sub-dir
(after! lsp-mode
  (setq lsp-auto-guess-root t))
