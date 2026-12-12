;;; doom/.config/doom/config/close_buffer.el -*- lexical-binding: t; -*-

;; close open bufdffer
(map! "C-q" #'kill-this-buffer)


;;; switch  btween buffer with  alt+key
(defun my/centaur-tabs-tab-label (tab)
  (let* ((tabs (centaur-tabs-view (centaur-tabs-current-tabset)))
         (pos (cl-position tab tabs :test #'equal))
         (name (format "%s" (car tab))))
    (if pos
        (format " %d.%s " (1+ pos) name)
      (format " %s " name))))

(after! centaur-tabs
  (setq centaur-tabs-tab-label-function #'my/centaur-tabs-tab-label))

(map! :g "M-1" #'centaur-tabs-select-visible-tab
      :g "M-2" #'centaur-tabs-select-visible-tab
      :g "M-3" #'centaur-tabs-select-visible-tab
      :g "M-4" #'centaur-tabs-select-visible-tab
      :g "M-5" #'centaur-tabs-select-visible-tab
      :g "M-6" #'centaur-tabs-select-visible-tab
      :g "M-7" #'centaur-tabs-select-visible-tab
      :g "M-8" #'centaur-tabs-select-visible-tab
      :g "M-9" #'centaur-tabs-select-visible-tab)

(after! vterm
  (dolist (n (number-sequence 1 9))
    (add-to-list 'vterm-keymap-exceptions (format "M-%d" n))))
