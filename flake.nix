{
  description = "NixOS tutorial first flake help";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia-shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hyprland-contrib = {
      url = "github:hyprwm/contrib";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    llama-cpp = {
      url = "github:ggml-org/llama.cpp";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs =
    {
      nixpkgs,
      home-manager,
      ...
    }@inputs:
    let
      lib = nixpkgs.lib;
      system = "x86_64-linux";
      # Get list of server directories
      serverDirs = lib.attrNames (builtins.readDir ./server-hosts);
      # Filter to only include directories that start with "jospNix"
      serverHosts = lib.filter (name: lib.hasPrefix "jospNix" name) serverDirs;
      # Create nixosConfigurations for each server
      serverConfigs = lib.genAttrs serverHosts (
        name:
        lib.nixosSystem {
          inherit system;
          modules = [
            { networking.hostName = name; }
            (./server-hosts + "/${name}/configuration.nix")
            ./server-hosts/server-base.nix
            ./server-hosts/server-packages.nix
            ./hardware-configs/server.nix
            ./packages/shared.nix
            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                users.josp = import ./server-hosts/server-home.nix;
                backupFileExtension = "backup";
                extraSpecialArgs = { inherit inputs; };

              };

            }
          ];
          specialArgs = { inherit inputs; };
        }
      );
    in
    {
      nixosConfigurations = lib.recursiveUpdate serverConfigs {
        jospNixLaptop = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            { networking.hostName = "jospNixLaptop"; }
            ./configuration.nix
            ./hardware-configs/laptop.nix
            ./nvidia-config.nix
            ./noctalia.nix
            ./smb.nix
            ./nfs-configs/josp.nix

            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                users.josp = import ./home.nix;
                backupFileExtension = "backup";
                extraSpecialArgs = { inherit inputs; };

              };

            }
          ];
          specialArgs = {
            inherit inputs;
          };
        };

        jospNixDesktop = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            { networking.hostName = "jospNixDesktop"; }
            ./configuration.nix
            ./hardware-configs/desktop.nix
            ./noctalia.nix
            ./smb.nix
            ./nfs-configs/josp.nix
            ./llama-cpp.nix
            ./packages/amd.nix

            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                users.josp = import ./home.nix;
                backupFileExtension = "backup";
                extraSpecialArgs = { inherit inputs; };

              };

            }
          ];

          specialArgs = {
            inherit inputs;
          };
        };
      };
    };
}
