{ pkgs, ... }:

{
  home.username = "rob";
  home.homeDirectory = "/home/rob";
  # Preserve the Home Manager stateVersion once initialized.
  home.stateVersion = "25.11";

  programs.home-manager.enable = true;
  xdg.configFile."hypr/hyprland.conf".source = ./hyprland.conf;

  home.packages = with pkgs; [
    brightnessctl
    kitty
    mako
    waybar
    wl-clipboard
    wofi
  ];
}
