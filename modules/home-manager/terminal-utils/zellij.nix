{ config, lib, pkgs, ... }:

{
  options = {
    zellij.enable = lib.mkEnableOption "zellij";
  };

  config = lib.mkIf config.zellij.enable {
    programs.zellij = {
      enable = true;
      settings = {
        show_startup_tips = false;
        default_layout = "compact";
      };
    };
  };
}
