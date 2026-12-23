{
  inputs = {
    opt-out.url = "path:..";
    home-manager.url = "github:nix-community/home-manager";
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin";
      inputs.nixpkgs.follows = "home-manager/nixpkgs";
    };
  };

  outputs =
    {
      opt-out,
      home-manager,
      nix-darwin,
      ...
    }:
    let
      inherit (home-manager.inputs) nixpkgs;
      inherit (nixpkgs) lib;

      platforms = {
        homeManager = {
          modules = opt-out.homeManagerModules;
          load =
            modules:
            home-manager.lib.homeManagerConfiguration {
              pkgs = nixpkgs.legacyPackages.x86_64-linux;
              modules = modules ++ [
                {
                  home = {
                    username = "someone";
                    homeDirectory = "/home/someone";
                    stateVersion = "26.11";
                  };
                }
              ];
            };
          variables = config: config.home.sessionVariables;
          loginFile = config: config.home.sessionVariablesPackage.text;
        };

        nixos = {
          modules = opt-out.nixosModules;
          load =
            modules:
            lib.nixosSystem {
              modules = modules ++ [
                {
                  nixpkgs.hostPlatform = "x86_64-linux";
                  system.stateVersion = "26.11";
                }
              ];
            };
          variables = config: config.environment.variables;
          loginFile = config: config.system.build.setEnvironment.text;
        };

        darwin = {
          modules = opt-out.darwinModules;
          load =
            modules:
            nix-darwin.lib.darwinSystem {
              modules = modules ++ [
                {
                  nixpkgs.hostPlatform = "aarch64-darwin";
                  system.stateVersion = 6;
                }
              ];
            };
          variables = config: config.environment.variables;
          loginFile = config: config.system.build.setEnvironment.text;
        };
      };

      lost = lib.mapAttrs (
        _: platform:
        lib.mapAttrs
          (
            _: modules:
            let
              arrived = platform.variables (platform.load modules).config;
            in
            lib.attrNames (lib.filterAttrs (name: value: arrived.${name} or null != value) opt-out.variables)
          )
          {
            default = [ platform.modules.default ];
            individual = lib.attrValues (removeAttrs platform.modules [ "default" ]);
          }
      ) platforms;
    in
    {
      modulesLoad =
        assert lib.assertMsg (lib.all (lib.all (names: names == [ ])) (
          map lib.attrValues (lib.attrValues lost)
        )) "these variables never arrive: ${builtins.toJSON lost}";
        true;

      loginFiles = lib.mapAttrs (
        _: platform: platform.loginFile (platform.load [ platform.modules.default ]).config
      ) platforms;
    };
}
