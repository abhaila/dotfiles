# Homebrew (Apple silicon first, then Intel)
if [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [ -x /usr/local/bin/brew ]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi
export HOMEBREW_NO_ANALYTICS=1

# oh-my-zsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(git)
[ -f "$ZSH/oh-my-zsh.sh" ] && source "$ZSH/oh-my-zsh.sh"

# Syntax highlighting (installed by Homebrew)
if [ -n "$HOMEBREW_PREFIX" ] && [ -f "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]; then
  source "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
fi

# PATH
export BUN_INSTALL="$HOME/.bun"
export PATH="$HOME/.local/bin:$BUN_INSTALL/bin:$PATH"
[ -d "$HOME/.git-ai/bin" ] && export PATH="$HOME/.git-ai/bin:$PATH"
[ -d "$HOME/.cubic/bin" ] && export PATH="$HOME/.cubic/bin:$PATH"
[ -s "$BUN_INSTALL/_bun" ] && source "$BUN_INSTALL/_bun"

# Runtimes (Java, Node, Python and more)
command -v mise > /dev/null && eval "$(mise activate zsh)"

# Per-directory environment
command -v direnv > /dev/null && eval "$(direnv hook zsh)"

# Locale
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8
export EDITOR=vim

# Aliases
[ -f "$HOME/.aliases" ] && source "$HOME/.aliases"

# Secrets. Do not put a secret in this file. This file is in a public repo.
# ~/.config/secrets.env.tpl holds 1Password references (op://...), not values.
# Run `load-secrets` to export the values into the current shell.
load-secrets() {
  local tpl="$HOME/.config/secrets.env.tpl"
  [ -f "$tpl" ] || { echo "No $tpl. Copy secrets.env.tpl.example from the dotfiles repo."; return 1; }
  eval "$(op inject -i "$tpl")" && echo "Secrets loaded."
}

# Machine-specific settings that do not belong in the repo
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"
