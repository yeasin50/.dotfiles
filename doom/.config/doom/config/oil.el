;;; doom/.config/doom/config/oil.el -*- lexical-binding: t; -*-

(use-package! oil
  :commands (oil oil-jump)
  :init
  ;; Press '-' in Normal mode to open current directory in oil (exact oil.nvim binding)
  (map! :n "-" #'oil-jump)
  :config
  (map! :map oil-mode-map
        :n "-" #'oil-up
        :n "RET" #'oil-select
        :n "C-s" #'oil-select-horizontal
        :n "C-v" #'oil-select-vertical
        :n "H" #'oil-toggle-hidden))
