;;; doom/.config/doom/themes/tokyo_night_strom_theme.el -*- lexical-binding: t; -*-

(deftheme tokyo-night-storm
  "A custom Tokyo Night Storm theme.")

(let ((bg           "#24283b")
      (bg-dark      "#1f2335")
      (bg-highlight "#292e42")
      (bg-line      "#363d59")
      (bg-visual    "#3d4666")
      (fg           "#c0caf5")
      (fg-dark      "#a9b1d6")
      (comment      "#565f89")
      (border       "#1b1e2e")
      (blue         "#7aa2f7")
      (cyan         "#7dcfff")
      (teal         "#1abc9c")
      (green        "#9ece6a")
      (orange       "#ff9e64")
      (magenta      "#bb9af7")
      (red          "#f7768e")
      (yellow       "#e0af68"))

  (custom-theme-set-faces
   'tokyo-night-storm

   ;; Core UI
   `(default ((t (:background ,bg :foreground ,fg))))
   `(cursor ((t (:background ,blue))))
   `(region ((t (:background ,bg-visual :extend t))))
   `(secondary-selection ((t (:background ,bg-highlight :extend t))))
   `(highlight ((t (:background ,bg-highlight))))
   `(hl-line ((t (:background ,bg-line :extend t))))
   `(fringe ((t (:background ,bg :foreground ,comment))))
   `(vertical-border ((t (:foreground ,border))))
   `(window-divider ((t (:foreground ,border))))
   `(window-divider-first-pixel ((t (:foreground ,border))))
   `(window-divider-last-pixel ((t (:foreground ,border))))
   `(shadow ((t (:foreground ,comment))))
   `(minibuffer-prompt ((t (:foreground ,blue :weight bold))))
   `(link ((t (:foreground ,cyan :underline t))))
   `(link-visited ((t (:foreground ,magenta :underline t))))
   `(button ((t (:foreground ,cyan :underline t))))

   ;; Mode line & Header line
   `(mode-line ((t (:background ,bg-dark :foreground ,fg :box (:line-width 4 :color ,bg-dark)))))
   `(mode-line-inactive ((t (:background ,bg-dark :foreground ,comment :box (:line-width 4 :color ,bg-dark)))))
   `(mode-line-emphasis ((t (:foreground ,blue :weight bold))))
   `(header-line ((t (:background ,bg-dark :foreground ,fg))))

   ;; Tab bar / Centaur-tabs
   `(tab-line ((t (:background ,bg-dark :foreground ,fg-dark))))
   `(tab-bar ((t (:background ,bg-dark :foreground ,fg-dark))))
   `(centaur-tabs-default ((t (:background ,bg-dark :foreground ,fg-dark))))
   `(centaur-tabs-selected ((t (:background ,bg :foreground ,fg :weight bold))))
   `(centaur-tabs-unselected ((t (:background ,bg-dark :foreground ,comment))))
   `(centaur-tabs-selected-modified ((t (:background ,bg :foreground ,blue :weight bold))))
   `(centaur-tabs-unselected-modified ((t (:background ,bg-dark :foreground ,blue))))
   `(centaur-tabs-active-bar-face ((t (:background ,cyan))))
   `(centaur-tabs-close-selected ((t (:background ,bg :foreground ,fg))))
   `(centaur-tabs-close-unselected ((t (:background ,bg-dark :foreground ,comment))))

   ;; Line numbers
   `(line-number ((t (:foreground ,comment :background ,bg))))
   `(line-number-current-line ((t (:foreground ,yellow :background ,bg-line :weight bold))))

   ;; Parentheses & Symbol highlights
   `(show-paren-match ((t (:background ,bg-visual :foreground ,cyan :weight bold))))
   `(show-paren-mismatch ((t (:background ,red :foreground ,bg-dark :weight bold))))
   `(highlight-symbol-face ((t (:background ,bg-highlight :underline ,blue))))
   `(isearch ((t (:background ,orange :foreground ,bg-dark :weight bold))))
   `(lazy-highlight ((t (:background ,bg-visual :foreground ,fg))))

   ;; Syntax highlighting (font-lock)
   `(font-lock-comment-face ((t (:foreground ,comment :italic t))))
   `(font-lock-doc-face ((t (:foreground ,comment :italic t))))
   `(font-lock-string-face ((t (:foreground ,green))))
   `(font-lock-keyword-face ((t (:foreground ,magenta))))
   `(font-lock-function-name-face ((t (:foreground ,blue))))
   `(font-lock-variable-name-face ((t (:foreground ,fg))))
   `(font-lock-type-face ((t (:foreground ,cyan))))
   `(font-lock-constant-face ((t (:foreground ,orange))))
   `(font-lock-builtin-face ((t (:foreground ,cyan))))
   `(font-lock-warning-face ((t (:foreground ,red :weight bold))))
   `(font-lock-number-face ((t (:foreground ,orange))))
   `(font-lock-operator-face ((t (:foreground ,cyan))))
   `(font-lock-negation-char-face ((t (:foreground ,red))))

   ;; Completion & Popups (Vertico / Corfu / Orderless)
   `(completions-common-part ((t (:foreground ,blue :weight bold))))
   `(completions-first-difference ((t (:foreground ,cyan :weight bold))))
   `(orderless-match-face-0 ((t (:foreground ,blue :weight bold))))
   `(orderless-match-face-1 ((t (:foreground ,magenta :weight bold))))
   `(orderless-match-face-2 ((t (:foreground ,green :weight bold))))
   `(orderless-match-face-3 ((t (:foreground ,orange :weight bold))))
   `(vertico-current ((t (:background ,bg-line :foreground ,fg :weight bold :extend t))))
   `(corfu-default ((t (:background ,bg-dark :foreground ,fg))))
   `(corfu-current ((t (:background ,bg-line :foreground ,fg :weight bold))))
   `(corfu-bar ((t (:background ,comment))))
   `(corfu-border ((t (:background ,border))))

   ;; Org-mode
   `(org-level-1 ((t (:foreground ,blue :weight bold))))
   `(org-level-2 ((t (:foreground ,magenta :weight bold))))
   `(org-level-3 ((t (:foreground ,cyan :weight bold))))
   `(org-level-4 ((t (:foreground ,green))))
   `(org-level-5 ((t (:foreground ,yellow))))
   `(org-level-6 ((t (:foreground ,orange))))
   `(org-block ((t (:background ,bg-dark :extend t))))
   `(org-block-begin-line ((t (:background ,bg-dark :foreground ,comment :italic t :extend t))))
   `(org-block-end-line ((t (:background ,bg-dark :foreground ,comment :italic t :extend t))))
   `(org-code ((t (:foreground ,green))))
   `(org-verbatim ((t (:foreground ,cyan))))
   `(org-link ((t (:foreground ,cyan :underline t))))
   `(org-quote ((t (:foreground ,fg-dark :italic t))))
   `(org-todo ((t (:foreground ,red :weight bold))))
   `(org-done ((t (:foreground ,green :weight bold))))

   ;; Git / Diff-hl
   `(diff-hl-insert ((t (:foreground ,teal :background ,teal))))
   `(diff-hl-change ((t (:foreground ,blue :background ,blue))))
   `(diff-hl-delete ((t (:foreground ,red :background ,red))))

   ;; Diagnostics & Misc
   `(error ((t (:foreground ,red :weight bold))))
   `(warning ((t (:foreground ,yellow :weight bold))))
   `(success ((t (:foreground ,green :weight bold))))
   `(escape-glyph ((t (:foreground ,orange))))
   `(trailing-whitespace ((t (:background ,red))))))

;;;###autoload
(when load-file-name
  (add-to-list 'custom-theme-load-path
               (file-name-as-directory (file-name-directory load-file-name))))

(provide-theme 'tokyo-night-storm)

;;; tokyo_night_strom_theme.el ends here
