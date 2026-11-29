{ config, pkgs, ... }:

{
  home.sessionPath = [ "$HOME/.local/share/mise/shims" "$HOME/.local/bin" ];

  home.sessionVariables.NPM_CONFIG_PREFIX = "${config.home.homeDirectory}/.local";

  xdg.configFile."mise/config.toml".text = ''
    [tools]
    node = "24"
    python = "latest"
    rust = "stable"
    go = "latest"

    [settings]
    idiomatic_version_file_enable_tools = ["node", "python", "rust", "go"]
  '';

  programs.fd = {
    enable = true;
    package = null;
    ignores = [
      ".git/"
      "node_modules/"
      ".direnv/"
      "target/"
      "__pycache__/"
    ];
  };

  home.file.".ripgreprc".text = ''
    --smart-case
    --hidden
    --glob=!.git/*
    --glob=!node_modules/*
    --glob=!.direnv/*
    --glob=!target/*
  '';

  home.sessionVariables = {
    RIPGREP_CONFIG_PATH = "$HOME/.ripgreprc";
  };

  programs.btop = {
    enable = true;
    package = null;
    settings = {
      color_theme = "vesper";
      theme_background = true;
    };
  };
  home.file.".config/btop/themes/vesper.theme".source = ../../config/btop/themes/vesper.theme;

  programs.bat = {
    enable = true;
    config = {
      theme = "Vesper";
      style = "numbers,changes";
      tabs = "2";
    };
    themes.Vesper = {
      src = ../../config/bat/themes;
      file = "Vesper.tmTheme";
    };
  };

  programs.gh = {
    enable = true;
    settings = {
      version = "1";
      git_protocol = "https";
      prompt = "enabled";
      prefer_editor_prompt = "disabled";
      pager = "";
      aliases.co = "pr checkout";
      color_labels = "disabled";
      accessible_colors = "disabled";
      accessible_prompter = "disabled";
      spinner = "enabled";
    };
  };
}
