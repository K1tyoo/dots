{ pkgs, ... }:

{
  homebrew = {
    enable = true;

    onActivation.cleanup = "none";

    taps = [];

    brews = [
      "bash"
      "starship"
      "tmux"
      "neovim"
      "btop"
      "mole"

      "fd"
      "fzf"
      "ripgrep"
      "zoxide"
      "eza"
      "bat"
      "television"

      "ast-grep"
      "gh"
      "git-lfs"
      "gnupg"
      "scc"
      "typos-cli"
      "glow"
      "awscli"
      "tlrc"
      "docker"

      "mise"
      "pipx"
      "uv"
      "ruff"
      "ty"

      "ffmpeg"
      "imagemagick"
      "poppler"
      "resvg"

      "jq"
      "sqlite"
      "redis"
      "postgresql@18"

      "curl"
      "wget"
      "cloudflared"
      "nginx"
      "openssh"

      "sevenzip"
      "zstd"
      "xz"

      "openssl@3"
      "readline"
      "ncurses"
      "gettext"
      "ca-certificates"
    ];

    casks = [
      "alcove"
      "cleanshot"
      "iina"
      "localsend"
      "maczip"
      "mos@beta"
      "notion"
      "raycast"
      "chatgpt"
      "grok-bot"
      "linear"
      "telegram"
      "tailscale-app"
      "surge"

      "ghostty"
      "cursor"
      "docker-desktop"
      "git-credential-manager"
      "google-chrome"
      "figma"

      "font-geist"
      "font-geist-mono-nerd-font"
    ];
  };
}
