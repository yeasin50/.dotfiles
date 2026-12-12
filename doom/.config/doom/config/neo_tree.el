;;; doom/.config/doom/config/neo_tree.el -*- lexical-binding: t; -*-

(map! :leader
      :desc "Toggle file tree" "e" #'+treemacs/toggle)

(after! treemacs
  (setq treemacs-width 34
        treemacs-width-is-initially-locked nil
        treemacs-indentation 2
        treemacs-show-hidden-files t
        treemacs-display-in-side-window t
        window-resize-pixelwise t
        window-divider-default-places 'right-only
        window-divider-default-right-width 4)
  (window-divider-mode 1)
  (treemacs-indent-guide-mode t)
  (treemacs-follow-mode t)
  (treemacs-filewatch-mode t)
  (add-hook 'treemacs-mode-hook (lambda () (display-line-numbers-mode -1)))

  (defun my/treemacs-delete ()
    "Delete the file or directory at point in Treemacs."
    (interactive)
    (cond
     ((fboundp 'treemacs-delete-file) (call-interactively #'treemacs-delete-file))
     ((fboundp 'treemacs-delete-single-node) (call-interactively #'treemacs-delete-single-node))
     (t (call-interactively #'treemacs-delete)))))

(after! (:and treemacs treemacs-evil)
  (define-key evil-treemacs-state-map (kbd "d") nil)
  (evil-define-key* 'treemacs treemacs-mode-map
    (kbd "RET") #'treemacs-RET-action
    (kbd "a")   #'treemacs-create-file
    (kbd "d")   #'my/treemacs-delete)
  (map! :map evil-treemacs-state-map
        "RET" #'treemacs-RET-action
        "a"   #'treemacs-create-file
        "d"   #'my/treemacs-delete)
  (evil-normalize-keymaps))
