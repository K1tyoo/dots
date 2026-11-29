{ config, lib, pkgs, ... }:

{
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
  };

  home.file.${config.programs.starship.configPath}.source =
    pkgs.runCommand "starship-config.toml" { } ''
      ${lib.getExe config.programs.starship.package} preset nerd-font-symbols --output preset.toml
      awk '
        BEGIN { print "add_newline = false" }
        { print }
        /^\[directory\]$/ { print "style = \"bold #FFC799\"" }
        /^\[git_branch\]$/ { print "style = \"bold #99FFE4\"" }
        END {
          print "\n[git_status]\nstyle = \"bold #FFC799\""
          print "\n[character]"
          print "success_symbol = \"[❯](bold #99FFE4)\""
          print "error_symbol = \"[❯](bold #FF8080)\""
          print "vimcmd_symbol = \"[❮](bold #99FFE4)\""
        }
      ' preset.toml > "$out"
    '';
}
