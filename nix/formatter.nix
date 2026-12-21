{ pkgs }:
pkgs.writeShellApplication {
  name = "nix3-fmt-wrapper";
  runtimeInputs = builtins.attrValues {
    inherit (pkgs)
      nixfmt
      fd
      ;
  };
  text = ''
    fd "$@" -t f -e nix -x nixfmt -q '{}'
  '';
}
