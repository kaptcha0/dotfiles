{ ... }: {
  nix-homebrew = {
    trust.formulae = [
      "homebrew/homebrew-core/bettercap"
      "homebrew/homebrew-core/yt-dlp"
    ];
  };
}
