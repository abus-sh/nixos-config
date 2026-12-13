{
  pkgs,
  ...
}:
{
  # Flatpak and add FlatHub repo
  # https://wiki.nixos.org/wiki/Flatpak#Configure_Repositories_Globally
  services.flatpak.enable = true;
  systemd.services.configure-flathub-repo = {
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];
    wantedBy = [ "multi-user.target" ];
    path = [ pkgs.flatpak ];
    script = ''
      flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
    '';
  };
}
