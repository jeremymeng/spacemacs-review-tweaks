# review-tweaks

A private Spacemacs layer for a workflow that is mostly reading and
reviewing code, such as AI-authored PRs and local changes.

## What it changes

- Language layers no longer start LSP automatically. Run `M-x lsp` when you
  want go-to-definition, references, or hover. Starting the TypeScript
  server in a large monorepo took about 22 seconds. Each new worktree pays
  that cost again. To auto-start LSP for some modes only, set
  `review-tweaks-lsp-auto-start` to a list of modes, such as
  `'(rust-mode)`. Set it to `t` to restore auto-start.
- `global-so-long-mode` keeps generated files, lockfiles, and minified code
  with very long lines responsive.
- Spell checking runs only in text modes, such as commit messages and
  Markdown. It no longer runs in code. Use `SPC t S` to toggle it in a
  buffer.
- Flycheck checks only on save, not on open or while typing.
- treemacs no longer watches the file system. Use `g r` in treemacs to
  refresh.
- Magit highlights word-level changes in all diff hunks
  (`magit-diff-refine-hunk 'all`).
- Built-in VC is off (`vc-handled-backends` is `nil`). It ran 4–6 Git
  processes on every file open, about 0.7 seconds on Windows. Magit is
  unaffected. The mode line no longer shows the branch. To use `C-x v` in
  one buffer, run `M-x review-tweaks/vc-enable-here`. Magit alternatives:
  `SPC g f d` (diff file), `SPC g b` (blame), `SPC g f l` (file log).

## Install

Clone the layer into your Spacemacs private layers directory. The target
directory must be named `review-tweaks`:

```sh
git clone https://github.com/jeremymeng/spacemacs-review-tweaks.git ~/.emacs.d/private/review-tweaks
```

On Windows PowerShell, use `$HOME` instead of `~` if needed:

```powershell
git clone https://github.com/jeremymeng/spacemacs-review-tweaks.git "$HOME\.emacs.d\private\review-tweaks"
```

Then add `review-tweaks` to `dotspacemacs-configuration-layers` after the
language, `git`, `spell-checking`, `syntax-checking`, and `treemacs` layers.
