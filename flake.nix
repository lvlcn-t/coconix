{
  description = "lvlcn-t's declarative NixOS and Home Manager configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    lvlcn-nur = {
      url = "github:lvlcn-t/nur";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    stylix = {
      url = "github:nix-community/stylix/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-vscode-extensions = {
      url = "github:nix-community/nix-vscode-extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    kickstart-nvim = {
      url = "github:lvlcn-t/kickstart.nvim";
      flake = false;
    };
  };

  outputs =
    inputs@{
      nixpkgs,
      home-manager,
      nix-darwin,
      ...
    }:
    let
      machines = import ./machines.nix;
      features = import ./lib/features.nix {
        lib = nixpkgs.lib;
        featuresDir = ./leaves;
      };
      mkWsl =
        {
          username,
          hostname,
          profile,
        }:
        nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = { inherit inputs username hostname; };
          modules = [
            ./roots/nixos.nix
            ./trees/wsl/nixos.nix
            profile
            home-manager.nixosModules.home-manager
            ({ config, ... }: {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                extraSpecialArgs = { inherit inputs username hostname; };
                users.${username} = {
                  imports = [ ./roots/default.nix ] ++ features.homeModules;
                  my.machine.role = config.my.machine.role;
                  myFeatures = config.myFeatures;
                };
              };
            })
          ]
          ++ features.nixosModules;
        };
      mkMac =
        {
          username,
          hostname,
          profile,
        }:
        nix-darwin.lib.darwinSystem {
          system = "aarch64-darwin";
          specialArgs = { inherit inputs username hostname; };
          modules = [
            ./roots/darwin.nix
            profile
            home-manager.darwinModules.home-manager
            ({ config, ... }: {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                extraSpecialArgs = { inherit inputs username hostname; };
                users.${username} = {
                  imports = [ ./roots/default.nix ] ++ features.homeModules;
                  my.machine.role = config.my.machine.role;
                  myFeatures = config.myFeatures;
                };
              };
            })
          ]
          ++ features.darwinModules;
        };
    in
    {
      formatter = {
        x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt;
        aarch64-darwin = nixpkgs.legacyPackages.aarch64-darwin.nixfmt;
      };

      nixosConfigurations = {
        wsl-private = mkWsl machines.wsl-private;
        wsl-work = mkWsl machines.wsl-work;
      };
      darwinConfigurations.mac-work = mkMac machines.mac-work;
    };
}
