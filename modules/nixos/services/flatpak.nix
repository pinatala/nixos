{
  flake.nixosModules.flatpak = { pkgs, ... }: {
    services.flatpak.enable = true;

    xdg.portal = {
      enable = true;

      extraPortals = with pkgs; [
        kdePackages.xdg-desktop-portal-kde
        xdg-desktop-portal-gtk
      ];

      config = {
        common.default = "kde";

        kde = {
          default = "kde";
        };
      };
    };

    systemd.services.flatpak-repo = {
      wantedBy = [ "multi-user.target" ];
      path = [ pkgs.flatpak ];
      script = ''
        flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
        flatpak remote-add --if-not-exists flatpark https://dl.flatpark.org/flatpark.flatpakrepo
      '';
    };
  };
}
