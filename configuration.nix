{ config, lib, pkgs, ... }:

{
  networking.hostName = "mars";
  networking.networkmanager.enable = true;

  # Intel graphics and built-in device firmware for the Intel MacBook Pro.
  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;
  hardware.enableAllFirmware = true;

  programs.hyprland.enable = true;
  programs.xwayland.enable = true;
  services.displayManager.gdm.enable = true;
  services.displayManager.defaultSession = "hyprland";
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  # Keep SSH available for remote administration. Preserve existing SSH keys,
  # hardening, and bootloader settings from the installed configuration.
  services.openssh.enable = true;

  services.power-profiles-daemon.enable = true;
  services.libinput.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
  security.rtkit.enable = true;

  users.users.rob = {
    isNormalUser = true;
    description = "Rob";
    extraGroups = [ "networkmanager" "wheel" "video" "input" ];
  };

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    users.rob = import ./home.nix;
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Preserve the value used when this NixOS installation was created.
  # Do not use this option to select or upgrade a release.
  system.stateVersion = "26.11";
}
