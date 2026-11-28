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
      # shortcut
      cfg = config.pastry.cache;
      # read cache from nixConfig
      readCache =
        flake:
        let
          nixConf = (import flake).nixConfig;
        in
        lib.zipListsWith (a: b: {
          url = a;
          publicKey = b;
        }) nixConf.extra-substituters nixConf.extra-trusted-public-keys;
    in
    {
      imports = [
        ./options.nix
        ../lib/options.nix
      ];

      options.pastry.cache = {
        enable = lib.mkEnableOption "pastry cache support" // {default = true;};
        flake = lib.mkOption {
          description = "flake path to automate reading from nixConfig";
          type = with lib.types; nullOr path;
          default = null;
        };
      };

      config = {
        flake = {
          lib = {
          inherit readCache;
          };
          # only expose the substituters
          cache = cfg.substituters;
        };
        pastry.cache.substituters = if (cfg.flake != null) then readCache cfg.flake else lib.mkDefault [];
      };
    };
}
