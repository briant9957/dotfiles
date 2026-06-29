# Optional zsh prompt setup managed by this dotfiles repo.
# This file is safe to source when Starship is not installed.

if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
fi
