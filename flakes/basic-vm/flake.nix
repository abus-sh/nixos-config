{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-26.11";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
      ...
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };
      in
      rec {
        nixosConfigurations.vm = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            ./vm.nix
          ];
        };

        packages.default = nixosConfigurations.vm.config.system.build.vm;
      }
    );
}
