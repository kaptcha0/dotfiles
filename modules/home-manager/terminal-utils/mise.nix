{ lib, config, pkgs, inputs, ... }:

{
  options = {
    mise.enable = lib.mkEnableOption "enable mise";
  };

  config = lib.mkIf config.mise.enable {
    programs.mise = {
      enable = true;

      enableZshIntegration = true;
      enableNushellIntegration = true;
      enableBashIntegration = true;
    };

    home.file.".config/mise/config.toml" = {
      source = inputs.self + /configs/mise/mise.toml;
    };
  };

}
