{config, ...}:
let stylix = config.home-manager.users.${config.system.primaryUser}.stylix;
in
{
  system.primaryUser = "kaptcha";

  system.defaults = {

    dock = {
      autohide = true;
      show-recents = false;
      tilesize = 32;

      persistent-apps = [
        "/Applications/Yab.app"
        "/Applications/Nix Apps/Zed.app"
        "/Applications/Nix Apps/Ghostty.app"
        "/Applications/Capacities.app"
        "/System/Applications/Mail.app"
        "/Applications/Spotify.app"
        {
          spacer.small = true;
        }
        "/Applications/Affinity.app"
        "/Applications/Logic Pro Creator Studio.app"
        "/Applications/Final Cut Pro Creator Studio.app"
        "/Applications/DaVinci Resolve.app"
        {
          spacer.small = true;
        }
      ];
    };

    finder = {
      AppleShowAllFiles = true;
      FXPreferredViewStyle = "clmv";
      FXRemoveOldTrashItems = true;
      ShowPathbar = true;
      ShowStatusBar = true;
    };

    loginwindow = {
      GuestEnabled = false;
    };

    NSGlobalDomain = {
      AppleICUForce24HourTime = true;
      AppleInterfaceStyle = "Dark";
      AppleInterfaceStyleSwitchesAutomatically = false;
      AppleShowAllFiles = true;
      KeyRepeat = 2;
    };
  };

  system.activationScripts.postActivation.text = ''
    if [ -x /usr/local/bin/desktoppr ]; then
      user=${config.system.primaryUser}
      launchctl asuser "$(id -u "$user")" sudo -u "$user" \
        /usr/local/bin/desktoppr "$(readlink -f ${stylix.image})"
    fi
  '';

# system.activationScripts.postActivation.text = ''
#     if [ -x /usr/local/bin/desktoppr ]; then
#       /usr/local/bin/desktoppr "$(readlink -f ${stylix.image})"
#     fi
#   '';
}
