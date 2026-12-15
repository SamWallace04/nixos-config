{ lib, ... }:
let
  inherit (lib) mkOption types;
in
{
  # Flake-level description of the homelab: addresses of the TrueNAS VMs and which
  # services Caddy should proxy. Read from any file via `config.my.homelab`.
  options.my.homelab = {
    nasAddress = mkOption {
      type = types.str;
      default = "192.168.1.214";
    };
  };
}
