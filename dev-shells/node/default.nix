{ pkgs, lib, ... }:
let
  _pkgs = pkgs.extend (
    _final: prev: rec {
      nodejs = prev.nodejs;
      yarn = prev.yarn.override { inherit nodejs; };
    }
  );
in
_pkgs.mkShellNoCC {
  name = "Node.js";
  buildInputs =
    (with pkgs; [
      nodejs
      pnpm
      yarn
      typescript-language-server
      vscode-css-languageserver
    ])
    # bun has no riscv64 build
    ++ lib.optional (lib.meta.availableOn pkgs.stdenv.hostPlatform pkgs.bun) pkgs.bun;
  shellHook = ''
    echo "node `node --version`"
  '';
}
