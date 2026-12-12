;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-
;; Personal Doom Emacs configuration.

(setq user-full-name "Md. Yeasin Sheikh"
      user-mail-address "")


(load! "config/appearance")

;; WakaTime
(use-package! wakatime-mode
  :config
  (global-wakatime-mode 1))



(use-package! md-mode
  :mode ("\\.md\\'" . md-mode)
  :init
  (unless (fboundp 'mixed-pitch-mode)
    (define-minor-mode mixed-pitch-mode "Dummy fallback." :lighter nil))
  (setq md-mode-auto-align-tables t
        md-mode-fold-front-matter-on-open t
        md-mode-toc-side 'left
        md-mode-toc-width 28
        md-render-prettify-tables t
        md-render-table-use-unicode-borders t
        md-render-table-wrap-columns t)
  :config
  (add-hook 'md-mode-hook (lambda () (flycheck-mode -1))))
;; :bind (:map md-mode-map
  ;;        ("C-c C-v" . md-mode-toggle-markup)
  ;;        ("C-c C-t" . md-mode-toggle-toc)))


;; Org
(setq org-directory "~/org/")

;; something bothered me
; (map! :leader
;       "f" nil)

;; prefer having  zz at .25 like instead of middle
;;
(defun my/evil-scroll-line-to-24 ()
  (interactive)
  (recenter (round (* (window-body-height) 0.24))))

(map! :n "zz" #'my/evil-scroll-line-to-24)

;; Navigation  using  fd-find
(map! :leader
      :desc "Recent files"             "SPC" #'recentf-open-files
      :desc "Find project files (fd)"  "f f" #'consult-fd
      :desc "Find word"                "f w" #'consult-ripgrep
      :desc "Open URL at point"        "g x" #'browse-url-at-point
      :desc "Search current buffer"    "/"   #'consult-line)

;; Visual line navigation
(global-visual-line-mode 1)


;; Tab & Indentation (2 spaces)
(setq-default tab-width 2
              standard-indent 2
              indent-tabs-mode nil)


(map! :leader
      "r" (lambda ()
            (interactive)
            (when (get-buffer "*vterm*")
              (with-current-buffer "*vterm*"
                (vterm-send-string "r")
                (vterm-send-return))))
      )


;;; end of config
(load! "config/toggle_term")
(load! "config/floating_window")
(load! "config/close_buffer")
(load! "config/lsp")
(load! "config/neo_tree")

(add-to-list 'custom-theme-load-path
             (expand-file-name "themes" doom-user-dir))

(setq doom-theme 'doom-one)
