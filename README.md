# dots

Apple Silicon macOS dotfiles managed with nix-darwin, Home Manager, and Homebrew.

## install

```bash
curl -fsSL https://raw.githubusercontent.com/k1tyoodev/dots/main/scripts/setup.sh | bash
```

## rebuild

```zsh
rebuild
```

## structure

- `hosts/kybook/` defines the Mac and its Home Manager configuration.
- `modules/darwin/` manages macOS settings and Homebrew.
- `modules/home/` configures the shell, terminal, editor, and tools.
- `config/` holds the app configs and theme files.

## stack

- zsh + Starship
- Ghostty + tmux
- Neovim
- Vesper dark
