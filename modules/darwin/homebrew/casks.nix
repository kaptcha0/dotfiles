{ ... }: {
  homebrew.casks = [
    "blip"
    "anytype"
    "capacities"
    "desktoppr"
    "orion"

    "raycast"
    "opencode-desktop"

    "wireshark-app"

    "obs"
    "droidcam-obs"

    "the-unarchiver"
  ];

  nix-homebrew = {
    trust.casks = [ ];
  };
}
