# dotfiles

This repo sets up a new Mac with my shell, git, runtimes, apps and Claude Code config.
It started as a fork of the [Le Wagon dotfiles](https://github.com/lewagon/dotfiles).

**Do not put a secret in this repo. The repo is public.**

## Install

1. Install [Homebrew](https://brew.sh). On a managed laptop, ask IT first.
2. Clone this repo to `~/code/dotfiles`.
3. Run `./install.sh --dry-run` and read the steps.
4. Run `./install.sh`.

The script is safe to run again. It moves each file that it replaces to `<file>.backup`.
Use `./install.sh --links` to link the config files without an install of the tools.

## What is in the repo

| File | Purpose |
|---|---|
| `zshrc` | Shell config: Homebrew, oh-my-zsh, mise, direnv, bun, `load-secrets` |
| `gitconfig` | Git aliases and defaults. It includes `~/.gitconfig.local` |
| `gitconfig.local.example` | Template for the git identity of the machine |
| `aliases` | Shell aliases |
| `vimrc` | Vim settings |
| `Brewfile` | Homebrew formulae and casks |
| `mise.toml.example` | Global runtime versions for mise |
| `secrets.env.tpl.example` | Template of 1Password references for `load-secrets` |
| `claude/` | Claude Code instructions, hooks and a settings template |
| `install.sh` | The installer |

## Files that stay on the machine

The installer makes these files from the templates. They are not in the repo.

| File | Content |
|---|---|
| `~/.gitconfig.local` | Git name, email and credential helpers |
| `~/.zshrc.local` | Shell settings for one machine only |
| `~/.config/secrets.env.tpl` | 1Password references |
| `~/.config/mise/config.toml` | Global runtime versions |
| `~/.claude/settings.json` | Claude Code settings |

## Manual steps after the install

1. Set the name and email in `~/.gitconfig.local`.
2. Sign in to 1Password and enable the 1Password CLI integration.
3. Set the item paths in `~/.config/secrets.env.tpl`. Run `load-secrets` to test them.
4. Make a new SSH key with `ssh-keygen -t ed25519`. Add the public key to GitHub. Do not copy the old key.
5. Run `gh auth login`.
6. Run `gcloud auth login` if the work uses Google Cloud.
7. Install Claude Code: `curl -fsSL https://claude.ai/install.sh | bash`.
8. Install the Claude Code skills:
   - gstack: clone `https://github.com/garrytan/gstack.git` to `~/.claude/skills/gstack`, then run `./setup`.
   - shaping skills: clone `https://github.com/rjs/shaping-skills.git` to `~/.local/share/shaping-skills`, then link each skill into `~/.claude/skills`.
   - gbrain: run `/setup-gbrain` in Claude Code.
9. Add the plugin marketplaces in Claude Code: `/plugin marketplace add abhaila/abstack` and `/plugin marketplace add cursor/plugins`.
10. Install git-ai if the work uses it.

## Update the Brewfile

Run `brew bundle dump --force --file=Brewfile` to record the packages of the current machine.

## Caution

Some tools run `git config --global` and write to `gitconfig` in this repo.
Move those entries to `~/.gitconfig.local` before you commit.
