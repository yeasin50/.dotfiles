;;; doom/.config/doom/config/neo_tree.el -*- lexical-binding: t; -*-


(use-package! neotree
  :config
  (setq neo-window-width 30
        neo-smart-open t
        neo-show-hidden-files t
        neo-create-file-auto-open t
        neo-theme 'nerd)

  :bind (:map neotree-mode-map
         ("a" . neotree-create-node)
         ("d" . neotree-delete-node)
         ("r" . neotree-rename-node)
         ("m" . neotree-move-node)))

(map! :leader
      "e" #'neotree-toggle)

(after! neotree
  (setq neo-theme 'nerd))
