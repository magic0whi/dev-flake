# All language dev shells. Shells whose `meta.platforms` excludes the host are dropped, so a Linux-only shell (e.g.
# CUDA) does not break evaluation on other systems.
{ pkgs, lib }:
let
  inherit (pkgs) callPackage;
in
lib.filterAttrs (_: lib.meta.availableOn pkgs.stdenv.hostPlatform) rec {
  c = callPackage ./c-cpp { };
  cpp = c;
  cuda = callPackage ./cuda { };
  cudaPython313 = callPackage ./cuda-python { inherit cuda; };
  latex = callPackage ./latex { };
  node = callPackage ./node { };
  python = callPackage ./python { };
  rust = callPackage ./rust { };
}
