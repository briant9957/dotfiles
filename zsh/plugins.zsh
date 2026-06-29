# Optional zsh plugins managed by this dotfiles repo.
# This file is safe to source when the plugins are not installed.

dotfiles_brew_prefix=""

if command -v brew >/dev/null 2>&1; then
  dotfiles_brew_prefix="$(brew --prefix 2>/dev/null)"
fi

if [ -n "$dotfiles_brew_prefix" ] && [ -r "$dotfiles_brew_prefix/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]; then
  source "$dotfiles_brew_prefix/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
elif [ -r "$HOME/.zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh" ]; then
  source "$HOME/.zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh"
fi

if [ -n "$dotfiles_brew_prefix" ] && [ -r "$dotfiles_brew_prefix/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]; then
  source "$dotfiles_brew_prefix/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
elif [ -r "$HOME/.zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]; then
  source "$HOME/.zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
fi

unset dotfiles_brew_prefix
