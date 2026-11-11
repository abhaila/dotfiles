#!/bin/zsh
# Set up a new Mac from this repo. It is safe to run this script again.
#
#   ./install.sh            Link the config files and install the tools.
#   ./install.sh --links    Link the config files only.
#   ./install.sh --dry-run  Show each step. Change nothing.

set -e

DOTFILES="${0:A:h}"
MODE="all"
DRY=""
for arg in "$@"; do
  case "$arg" in
    --links) MODE="links" ;;
    --dry-run) DRY="1" ;;
    *) echo "Unknown option: $arg"; exit 1 ;;
  esac
done

say() { echo "-----> $1"; }
run() { if [ -n "$DRY" ]; then echo "       (dry run) $*"; else "$@"; fi; }

# Link $1 (a file in the repo) to $2. Move an existing file to $2.backup first.
link() {
  local source="$DOTFILES/$1" target="$2"
  if [ -L "$target" ] && [ "$(readlink "$target")" = "$source" ]; then
    return
  fi
  if [ -e "$target" ] || [ -L "$target" ]; then
    say "Move $target to $target.backup"
    run mv "$target" "$target.backup"
  fi
  say "Link $target"
  run mkdir -p "${target:h}"
  run ln -s "$source" "$target"
}

# Copy $1 (a file in the repo) to $2 only if $2 does not exist.
seed() {
  local source="$DOTFILES/$1" target="$2"
  [ -e "$target" ] && return
  say "Make $target from $1. Edit this file."
  run mkdir -p "${target:h}"
  run cp "$source" "$target"
  run chmod 600 "$target"
}

# 1. Config files
link zshrc "$HOME/.zshrc"
link gitconfig "$HOME/.gitconfig"
link aliases "$HOME/.aliases"
link vimrc "$HOME/.vimrc"
link claude/CLAUDE.md "$HOME/.claude/CLAUDE.md"
link claude/RTK.md "$HOME/.claude/RTK.md"
link claude/hooks/cap-bash-output "$HOME/.claude/hooks/cap-bash-output"
link claude/hooks/shaping-ripple.sh "$HOME/.claude/hooks/shaping-ripple.sh"

seed gitconfig.local.example "$HOME/.gitconfig.local"
seed secrets.env.tpl.example "$HOME/.config/secrets.env.tpl"
seed mise.toml.example "$HOME/.config/mise/config.toml"
seed claude/settings.example.json "$HOME/.claude/settings.json"

if [ "$MODE" = "links" ]; then
  say "Links are complete."
  exit 0
fi

# 2. Homebrew and the packages in the Brewfile
if ! command -v brew > /dev/null; then
  if [ -x /opt/homebrew/bin/brew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  else
    echo "Homebrew is not installed. Install it from https://brew.sh, then run this script again."
    echo "On a managed laptop, ask IT if Homebrew is permitted."
    exit 1
  fi
fi
say "Install the Homebrew packages"
run brew bundle --file="$DOTFILES/Brewfile" || say "Some packages did not install. Read the output above."

# 3. oh-my-zsh
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  say "Install oh-my-zsh"
  run git clone --depth 1 https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
fi

# 4. Runtimes
if command -v mise > /dev/null; then
  say "Install the runtimes with mise"
  run mise install
fi

# 5. Global npm packages
if command -v npm > /dev/null; then
  say "Install the global npm packages"
  run npm install --global pnpm vercel
fi

say "The automatic steps are complete. Do the manual steps in README.md."
