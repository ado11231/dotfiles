# dotfiles

<p align="center">
  <img src="mac/screenshots/fastfetch.png" alt="macOS fastfetch" width="720">
</p>

```sh
brew install chezmoi
git clone https://github.com/ado11231/dotfiles.git ~/.local/share/chezmoi
mkdir -p ~/.config/chezmoi
echo 'sourceDir = "~/.local/share/chezmoi/mac"' > ~/.config/chezmoi/chezmoi.toml
chezmoi apply
```

