{
  pkgs ? import (import ./nix/flake-parse.nix "nixpkgs") {
    system = builtins.currentSystem;
  },
}:
{
  shell = import ./nix/shell.nix { inherit pkgs; };
  formatter = import ./nix/formatter.nix { inherit pkgs; };
  packages = rec {
    default = pkgs.callPackage ./nix/package.nix { };
    finit = default;
  };
}
