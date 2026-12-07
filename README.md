# nix-mars

Flake-based NixOS 26.11 configuration for an Intel 2016 MacBook Pro.
Hyprland is enabled, with Home Manager managing Rob's desktop configuration.

## Before rebuilding remotely

This repository does not include `hardware-configuration.nix`, which is
machine-generated and contains your filesystem and swap details. Preserve the
file from the installed system. Also preserve the bootloader, SSH keys, SSH
hardening, and any other machine-specific settings from the working
`/etc/nixos/configuration.nix`.

1. Clone this repo somewhere outside `/etc/nixos`, or merge it into your
   existing configuration without removing the known-good setup.
2. Copy the installed system's generated hardware file into this checkout:
   `cp /etc/nixos/hardware-configuration.nix ~/nix-mars/`.
3. Carry over your installed bootloader settings and SSH authentication/keys.
   This config enables OpenSSH but cannot recreate authorized keys.
4. Check `system.stateVersion` and `home.stateVersion` against the values in
   your existing installation. Preserve the original installation value.
5. Confirm the local user is `rob` and the machine can authenticate to this
   private GitHub repository (SSH keys are recommended for pulls).

The flake follows NixOS 26.11 and the matching Home Manager 26.11 release.
After reviewing the settings and adding your hardware file:

```sh
cd ~/nix-mars
nix flake update
sudo nixos-rebuild build --flake .#mars
```

Keep your SSH session open and test before switching:

```sh
sudo nixos-rebuild test --flake .#mars
```

After verifying networking, login, and Hyprland:

```sh
sudo nixos-rebuild switch --flake .#mars
```

## Updating later

```sh
cd ~/nix-mars
git pull --ff-only
sudo nixos-rebuild test --flake .#mars
sudo nixos-rebuild switch --flake .#mars
```

The lockfile pins inputs. Normal pulls use pinned revisions. To update
nixpkgs and Home Manager intentionally, run `nix flake update`, review the
lockfile changes, then build and test before switching.

## Ricing Hyprland

Home Manager places the config at `/home/rob/.config/hypr/hyprland.conf`.
Edit `hyprland.conf` in the repository, commit and pull your changes, then
rebuild. Super+Enter launches Kitty, Super+D opens Wofi, and Super+Q closes a
window. Waybar and Mako start with the session.
