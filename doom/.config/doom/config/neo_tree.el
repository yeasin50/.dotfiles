;;; doom/.config/doom/config/neo_tree.el -*- lexical-binding: t; -*-

(setq doom-themes-treemacs-theme "doom-colors")

(map! :leader
      :desc "Toggle file tree" "e" #'treemacs)

(after! treemacs
  (treemacs-indent-guide-mode t)
  (setq treemacs-indent-guide-style 'line
        treemacs-indentation 2
        treemacs-width 30
        treemacs-show-hidden-files t
        treemacs-display-in-side-window t)

  (treemacs-follow-mode t)
  (treemacs-filewatch-mode t)
  (treemacs-git-mode 'deferred)

  (add-hook 'treemacs-mode-hook #'hide-mode-line-mode))

(after! treemacs-evil
  (map! :map evil-treemacs-state-map
        "a" #'treemacs-create-file
        "A" #'treemacs-create-dir
        "d" #'treemacs-delete-file
        "r" #'treemacs-rename-file
        "m" #'treemacs-move-file
        "s" #'treemacs-visit-node-horizontal-split
        "v" #'treemacs-visit-node-vertical-split
        "H" #'treemacs-toggle-show-dotfiles))
