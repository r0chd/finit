{ pkgs }:
pkgs.mkShell {
  name = "finit-devshell";
  packages = builtins.attrValues {
    inherit (pkgs)
      autoreconfHook
      pkg-config

      libcap
      libconfuse
      libite
      libuev
      libxcrypt
      util-linuxMinimal
      ;
  };
}
