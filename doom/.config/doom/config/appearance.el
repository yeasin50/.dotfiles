;;; doom/.config/doom/config/appearence.el -*- lexical-binding: t; -*-

;; Appearance
(setq doom-font (font-spec :family "JetBrainsMono Nerd Font" :size 18)
      display-line-numbers-type 'relative
      font-lock-maximum-decoration t)
(setq-default line-spacing 4)

(menu-bar-mode -1)


;; smooth scroll not working
(after! ultra-scroll
  (setq scroll-conservatively 101
        scroll-margin 3
        scroll-preserve-screen-position t)

  ;; Restore normal Evil half-page scrolling
  (define-key evil-motion-state-map (kbd "C-d") #'evil-scroll-down)
  (define-key evil-motion-state-map (kbd "C-u") #'evil-scroll-up))
;; < end of smooth  scroll


(use-package! markdown-mode
  :mode "\\.md\\'"
  :config
  (setq markdown-fontify-code-blocks-natively t
        markdown-header-scaling t
        markdown-hide-markup nil)

  (add-hook 'markdown-mode-hook #'visual-line-mode)
  (add-hook 'markdown-mode-hook #'mixed-pitch-mode))
