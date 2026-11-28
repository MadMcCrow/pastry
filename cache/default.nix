# lib/default.nix
# entrypoint : do imports
{
  inputs,
  self,
  ...
}:
{
  imports = [ ./options.nix ];
  # expose as a flake module for consumers
  flake.flakeModules.cache =
    {
      config,
      lib,
      ...
    }:
    let
      cfg = config.pastry.cache;
    in
    {
      imports = [
        ./options.nix
        ../lib/options.nix
      ];

      config = {
        lib = {
          # read cache from nixConfig
          readCache =
            flake:
            let
              nixConf = (import flake).nixConfig;
            in
            {
              url = builtins.head nixConf.extra-substituters;
              publicKey = builtins.head nixConf.extra-trusted-public-keys;
            };
        };
      };
    };
}
