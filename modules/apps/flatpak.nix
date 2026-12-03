{ inputs, ... }:
{
  # Flatpak + Flathub, with apps declared via nix-flatpak. For apps whose nixpkgs build is
  # too heavy to compile locally (e.g. Bambu Studio).
  # Apps are installed by flatpak-managed-install.service after a switch, so the first
  # switch returns before the download finishes: `journalctl -fu flatpak-managed-install`.
  flake.modules.nixos.flatpak = {
    imports = [ inputs.nix-flatpak.nixosModules.nix-flatpak ];

    services.flatpak = {
      enable = true; # needs xdg.portal, which programs.hyprland already enables
      # Flathub is the default remote.
      packages = [
        "com.bambulab.BambuStudio"
      ];
      # Weekly `flatpak update` timer (also updates once on each switch).
      update.auto = {
        enable = true;
        onCalendar = "weekly";
      };
      # Flatpaks installed by hand with `flatpak install` are left alone; ones removed from
      # `packages` above are uninstalled on the next switch.
    };
  };
}
