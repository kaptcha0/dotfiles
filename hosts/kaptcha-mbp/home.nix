{ self, globalNixpkgs, ... }:

{
  imports = [
    "${self}/modules/home-manager"
  ];

  nixpkgs = {
    inherit (globalNixpkgs) config overlays;
  };

  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  terminal-utils-bundle.enable = true;
  dev-utils-bundle.enable = true;
  cyber-utils-bundle = {
    enable = true;
  };
    jtr.enable = false;
    bettercap.enable = false;

  agents.enable = true;
  theming.enable = true;

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "26.05"; # Please read the comment before changing.

}
