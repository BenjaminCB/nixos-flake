{
  description = "A simple NixOS flake";

  inputs = {
    # NixOS official package source, using the nixos-25.05 branch here
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # niri fork with the built-in zoom feature.
    niri = {
      url = "github:BenjaminCB/niri/zoom";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nvf.url = "github:BenjaminCB/nvf";
    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    wooz = {
      url = "github:negrel/wooz";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # zen-browser = {
    #   url = "github:0xc000022070/zen-browser-flake";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
  };

  outputs = {
    nixpkgs,
    home-manager,
    stylix,
    ...
  } @ inputs: {
    nixosConfigurations = {
      desktop = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          stylix.nixosModules.stylix
          ./configuration.nix
          ./desktop-hardware-configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.bcb = {
              imports = [
                ./home.nix
                ./programs/niri/desktop-config.nix
              ];
            };

            # Optionally, use home-manager.extraSpecialArgs to pass
            # extraSpecialArgs = ...
          }
        ];
        specialArgs = {inherit inputs;};
      };
      laptop = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          stylix.nixosModules.stylix
          ./configuration.nix
          ./laptop-hardware-configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.bcb = {
              imports = [
                ./home.nix
                ./programs/niri/laptop-config.nix
                ./programs/batsignal.nix
              ];
            };

            # Optionally, use home-manager.extraSpecialArgs to pass
            # extraSpecialArgs = ...
          }
        ];
        specialArgs = {inherit inputs;};
      };
      worktop = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          stylix.nixosModules.stylix
          ./configuration.nix
          ./worktop-hardware-configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.bcb = {
              imports = [
                ./home.nix
                ./programs/niri/worktop-config.nix
                ./programs/batsignal.nix
              ];
            };

            # Optionally, use home-manager.extraSpecialArgs to pass
            # extraSpecialArgs = ...
          }
        ];
        specialArgs = {inherit inputs;};
      };
    };
  };
}
