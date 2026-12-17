;;; funcs.el --- review-tweaks layer functions -*- lexical-binding: t; -*-

(defvar review-tweaks-lsp-auto-start nil
  "Whether language layers may start LSP automatically.
nil means never (use `M-x lsp' on demand), t means always, and a list
of major modes allows only buffers derived from those modes.")

(defun review-tweaks//lsp-auto-start-p (&rest _)
  "Return non-nil if `lsp-deferred' may start LSP in this buffer."
  (if (listp review-tweaks-lsp-auto-start)
      (apply #'derived-mode-p review-tweaks-lsp-auto-start)
    review-tweaks-lsp-auto-start))

(defun review-tweaks/vc-enable-here ()
  "Enable Git VC in the current buffer only, then refresh its state."
  (interactive)
  (setq-local vc-handled-backends '(Git))
  (vc-refresh-state))
