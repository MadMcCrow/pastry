# lib/default.nix
# entrypoint : do imports
_: {
  imports = [ ./options.nix ];
  # expose as a flake module for consumers
  flake.flakeModules.cache = ./options.nix;
}
