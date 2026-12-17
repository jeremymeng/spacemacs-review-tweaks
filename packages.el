;;; packages.el --- review-tweaks layer packages -*- lexical-binding: t; -*-

;; Tweaks for a workflow that is mostly reading and reviewing code.
;; All packages are owned by other layers (or built in); this layer only
;; adjusts them.
(defconst review-tweaks-packages
  '(flycheck
    flyspell
    lsp-mode
    magit
    (so-long :location built-in)
    treemacs))

(defun review-tweaks/post-init-lsp-mode ()
  ;; Language layers call `lsp-deferred' from their mode hooks; only let it
  ;; start a server when `review-tweaks-lsp-auto-start' allows. `M-x lsp'
  ;; still starts one on demand.
  (advice-add 'lsp-deferred :before-while #'review-tweaks//lsp-auto-start-p))

(defun review-tweaks/post-init-flyspell ()
  ;; Keep spell checking in text modes (commit messages, markdown) only.
  (remove-hook 'prog-mode-hook #'flyspell-prog-mode))

(defun review-tweaks/post-init-flycheck ()
  (with-eval-after-load 'flycheck
    (setq flycheck-check-syntax-automatically '(save))))

(defun review-tweaks/init-so-long ()
  (global-so-long-mode 1))

(defun review-tweaks/post-init-treemacs ()
  (with-eval-after-load 'treemacs
    (treemacs-filewatch-mode -1)))

(defun review-tweaks/post-init-magit ()
  (with-eval-after-load 'magit-diff
    (setq magit-diff-refine-hunk 'all)))
