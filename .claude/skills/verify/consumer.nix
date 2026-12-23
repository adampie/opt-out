let
  opt-out = builtins.getFlake "git+file://${toString ../../..}?shallow=1";
  home-manager = builtins.getFlake "github:nix-community/home-manager";
  nix-darwin = builtins.getFlake "github:nix-darwin/nix-darwin";
  inherit (home-manager.inputs) nixpkgs;
in
{
  homeManager =
    (home-manager.lib.homeManagerConfiguration {
      pkgs = nixpkgs.legacyPackages.${builtins.currentSystem};
      modules = [
        opt-out.homeManagerModules.default
        {
          home = {
            username = "someone";
            homeDirectory = "/home/someone";
            stateVersion = "26.11";
          };
        }
      ];
    }).config.home.sessionVariablesPackage.text;

  nixos =
    (nixpkgs.lib.nixosSystem {
      modules = [
        opt-out.nixosModules.default
        {
          nixpkgs.hostPlatform = "x86_64-linux";
          system.stateVersion = "26.11";
        }
      ];
    }).config.system.build.setEnvironment.text;

  darwin =
    (nix-darwin.lib.darwinSystem {
      modules = [
        opt-out.darwinModules.default
        {
          nixpkgs.hostPlatform = "aarch64-darwin";
          system.stateVersion = 6;
        }
      ];
    }).config.system.build.setEnvironment.text;
}
