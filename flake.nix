{
  description = "My system config";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    nixpkgs,
    home-manager,
    ...
  }: let
    forAllSystems = nixpkgs.lib.genAttrs [
      "x86_64-linux"
      "aarch64-linux"
      "aarch64-darwin"
    ];
  in {
    formatter = forAllSystems (system: let pkgs = nixpkgs.legacyPackages.${system}; in pkgs.alejandra);

    nixosModules = {
      extra-extra = import ./modules/extra-extra.nix
    };

    nixosConfigurations = {
      cxyhost = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./nixos/work-i5/configuration.nix
          home-manager.nixosModules.home-manager
          self.nixosModules.extra-extra
          {
            home-manager.useUserPackages = true;
            home-manager.useGlobalPkgs = true;
            home-manager.users.cxywork = import ./home-manager/home.nix;
            home-manager.backupFileExtension = "backup";
          }
        ];
      };

      cxynix = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          self.nixosModules.extra-extra

          ./nixos/home-r9/configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useUserPackages = true;
            home-manager.useGlobalPkgs = true;
            home-manager.users.cxyengineer = import ./home-manager/home-r9.nix;
            home-manager.backupFileExtension = "backup";
          }
        ];
      };

      devShells = forAllSystems (system: let
        pkgs = nixpkgs.legacyPackages.${system};
      in {
        default = import ./shell.nix {inherit pkgs;};
      });
    };
  };
}
