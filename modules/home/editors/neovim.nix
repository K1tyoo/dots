{ config, pkgs, lib, ... }:

{
  home.packages = [ pkgs.tree-sitter pkgs.nil ];

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
  };

  home.file.".config/nvim" = {
    source = ../../../config/nvim;
    recursive = true;
  };
}
