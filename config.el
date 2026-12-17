;;; config.el --- review-tweaks layer configuration -*- lexical-binding: t; -*-

;; Built-in VC runs 4-6 git processes on every file open (about 0.7 s on
;; Windows). Magit does not need it. Use `review-tweaks/vc-enable-here' to
;; turn it on for one buffer when `C-x v' is wanted.
(setq vc-handled-backends nil)
