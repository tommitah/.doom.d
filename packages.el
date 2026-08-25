;;; $DOOMDIR/packages.el -*- lexical-binding: t; no-byte-compile: t -*-

;; CIDER is an IDE package for Clojure (what SLIME is to sbcl)
;; It's in melpa repositories
(package! cider)

;; Prime harpoon like package for managing bookmarks/tags in projects
(package! harpoon)

(package! alabaster-theme
  :recipe (:host github
           :repo "davidhmartin/alabaster-theme-emacs"))

(package! vite-test-mode
  :recipe (:host github
           :repo "chrishowejones/vite-test-mode"))

(package! opencode
  :recipe (:host codeberg :repo "sczi/opencode.el"))
