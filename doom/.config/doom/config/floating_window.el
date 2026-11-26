;;; doom/.config/doom/config/floating_window.el -*- lexical-binding: t; -*-


;;; shows floaoting  buffer instead of bottom; I just care about fileName(full path) like nvim

;; temporary load it; it wasn;t working without it or any pkg
(add-to-list 'load-path
             (expand-file-name
              ".local/straight/build-29.3/vertico-posframe"
              doom-emacs-dir))


;; Vertico Posframe
(use-package! vertico-posframe
  :after vertico
  :config
  (setq vertico-posframe-width 90
        vertico-posframe-height 12
        vertico-posframe-border-width 1
        vertico-posframe-parameters
        '((left-fringe . 24)
          (right-fringe . 24)
          (internal-border-width . 56))
        vertico-posframe-poshandler
        #'posframe-poshandler-frame-center)

  (vertico-posframe-mode 1))

;; Vertico
(after! vertico
  (setq vertico-count 10
        vertico-cycle t))

;; Hide file metadata in completion candidates
(after! marginalia
  (setq marginalia-annotators '(marginalia-annotators-light)))

;; Consult
(after! consult
  (setq consult-file-attributes nil))
