# lib/options.nix
# declare the option so we can merge flake.lib
{ inputs, ... }:
let
  # use the nixpkgs lib;
  inherit (inputs.nixpkgs) lib;

  # reuse option types for both ourselves and flake module
  cacheOption =
    with lib;
    mkOption {
      description = "Optional URL and public key configuration";
      type =
        with types;
        listOf (submodule {
          options = {
            url = lib.mkOption {
              description = "cache url";
              type = lib.types.str;
            };
            publicKey = lib.mkOption {
              description = "cache public key";
              type = lib.types.str;
            };
          };
        });
      default = null;
    };
in
{
  options.pastry.cache.substituters = cacheOption;
}
