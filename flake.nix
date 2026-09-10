{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    fh.url = "https://flakehub.com/f/DeterminateSystems/fh/*";
    nixgl.url = "github:nix-community/nixGL";

    niri-flake = {
      url = "github:sodiboo/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    mangowm = {
      url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    apple-fonts = {
      url = "github:Lyndeno/apple-fonts.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sf-mono-liga-src = {
      url = "github:shaunsingh/SFMono-Nerd-Font-Ligaturized";
      flake = false;
    };

    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:danth/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-homebrew.url = "github:zhaofengli/nix-homebrew";

    mac-app-util = {
      url = "github:hraban/mac-app-util";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Optional: Declarative tap management
    homebrew-core = {
      url = "github:homebrew/homebrew-core";
      flake = false;
    };

    homebrew-cask = {
      url = "github:homebrew/homebrew-cask";
      flake = false;
    };

    ## zsh plugins
    zsh-helix-mode = {
      url = "github:Multirious/zsh-helix-mode/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zsh-shift-select = {
      url = "github:jirutka/zsh-shift-select";
      flake = false; # no flake.nix in this repo
    };

    zsh-ssh = {
      url = "github:sunlei/zsh-ssh";
      flake = false; # no flake.nix in this repo
    };
  };
  outputs =
    {
      nixpkgs,
      home-manager,
      nix-darwin,
      nixgl,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      fh-overlay = final: prev: {
        fh = inputs.fh.packages."${prev.stdenv.hostPlatform.system}".default;
      };
      sf-mono-ligatures-overlay = (
        final: prev: {
          sf-mono-liga-bin = prev.stdenvNoCC.mkDerivation {
            pname = "sf-mono-liga-bin";
            version = "dev";
            src = inputs.sf-mono-liga-src;
            dontConfigure = true;
            installPhase = ''
              mkdir -p $out/share/fonts/opentype
              cp -R $src/*.otf $out/share/fonts/opentype/
            '';
          };
        }
      );
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
        overlays = [
          nixgl.overlay
          fh-overlay
          sf-mono-ligatures-overlay
        ];
      };
    in
    {
      homeConfigurations = {
        "kaptcha" = home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          extraSpecialArgs = { inherit inputs nixgl; };

          modules = [
            ./hosts/kaptcha0-laptop/home.nix
            ./modules/home-manager

            inputs.stylix.homeModules.stylix
            inputs.spicetify-nix.homeManagerModules.spicetify
            inputs.niri-flake.homeModules.niri
            inputs.niri-flake.homeModules.stylix
            inputs.noctalia.homeModules.default
            inputs.mangowm.hmModules.mango
          ];
        };

        "jkabunga" = home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          extraSpecialArgs = { inherit inputs nixgl; };

          modules = [
            ./hosts/work-wsl/home.nix
            ./modules/home-manager

            inputs.stylix.homeModules.stylix
            inputs.spicetify-nix.homeManagerModules.spicetify
            inputs.niri-flake.homeModules.niri
            inputs.niri-flake.homeModules.stylix
            inputs.noctalia.homeModules.default
            inputs.mangowm.hmModules.mango
          ];
        };
      };
      darwinConfigurations."JCs-MacBook-Pro" = nix-darwin.lib.darwinSystem {
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/kaptcha-mbp/system.nix
          ./modules/darwin

          inputs.stylix.darwinModules.stylix
          inputs.nix-homebrew.darwinModules.nix-homebrew
          inputs.mac-app-util.darwinModules.default
          home-manager.darwinModules.home-manager
        ];
      };
    };
}
