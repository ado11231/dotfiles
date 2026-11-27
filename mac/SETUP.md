# setup

### layout

Paths are relative to `mac/`.

```
dot_zshenv              → ~/.zshenv      cargo env
dot_zprofile            → ~/.zprofile    Homebrew
dot_zshrc               → ~/.zshrc       PATH, history, completion, tools, plugins
dot_gitconfig           → ~/.gitconfig
dot_Brewfile            → ~/.Brewfile    formulae, casks, VS Code extensions, cargo/npm globals
private_dot_config/     → ~/.config
  gh/config.yml           GitHub CLI
  git/ignore              global gitignore
  kitty/                  kitty.conf + light/dark/no-preference theme files
  macos/defaults.sh       Dock and Finder settings (run by hand)
  mise/config.toml        default runtime versions
  starship.toml           prompt
```

### install

```bash
# Homebrew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
eval "$(/opt/homebrew/bin/brew shellenv)"

# dotfiles: clone, point chezmoi at the mac/ folder, apply
brew install chezmoi
git clone https://github.com/ado11231/dotfiles.git ~/.local/share/chezmoi
mkdir -p ~/.config/chezmoi
echo 'sourceDir = "~/.local/share/chezmoi/mac"' > ~/.config/chezmoi/chezmoi.toml
chezmoi apply

# Rust (rustup is not in the Brewfile)
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --no-modify-path

# open a new terminal, then: packages, runtimes, macOS settings
brew bundle --global        # cargo/npm entries may fail on this first run
mise install                # node 24 + python 3.12.7
brew bundle --global        # second run installs the cargo/npm globals
bash ~/.config/macos/defaults.sh
```

Open a new terminal afterwards.

### not in this repo (copy by hand)

- `~/.ssh` keys, or make new ones and add them to GitHub
- `~/.npmrc` (has an npm auth token), or run `npm login`
- `gh auth login`, `doppler login`, `tailscale up`
- `~/esp/esp-idf` for the `get_idf` alias

### updating

```bash
chezmoi re-add                          # pull config changes back into the repo
brew bundle dump --global --force       # refresh the Brewfile
chezmoi re-add ~/.Brewfile
```

New settings for `defaults.sh` are added to the script by hand.
