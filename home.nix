{ config, pkgs, ... }:
let
  dotfiles = "${config.home.homeDirectory}/nixos-dotfiles/config";
  localfiles = "${config.home.homeDirectory}/nixos-dotfiles/local";
  create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;

  configs = {
    niri = "niri";
    nvim = "nvim";
    rofi = "rofi";
    kitty = "kitty";
    swaync = "swaync";
    waybar = "waybar";
    themes = "themes";
  };
in

{
  home.username = "krish";
  home.homeDirectory = "/home/krish";
  home.stateVersion = "25.05";
  programs.bash = {
    enable = true;
    shellAliases = {
      nrs = "sudo nixos-rebuild switch --flake ~/nixos-dotfiles#dope-nixos";
    };
    initExtra = ''
          export PATH="$HOME/.local/bin:$HOME/bin:$PATH"
      	  export PS1="\[\e[38;5;75m\]\u@\h \[\e[38;5;113m\]\w \[\e[38;5;189m\]\$ \[\e[0m\]"
    '';
  };

  home.packages = with pkgs; [
    ripgrep
    nixpkgs-fmt
    jq
    nodejs
    gcc
  ];
  xdg.configFile = builtins.mapAttrs
    (name: subpath: {
      source = create_symlink "${dotfiles}/${subpath}";
      recursive = true;
    })
    configs;

  home.file.".local/bin" = {
    source = create_symlink "${localfiles}/bin/";
    recursive = true;
  };
}
