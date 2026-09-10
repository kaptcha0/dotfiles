{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    anytype-cli

    bitwarden-desktop
    bitwarden-cli
  ];
}
