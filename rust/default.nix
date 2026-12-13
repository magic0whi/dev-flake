{ pkgs, lib, ... }:
(pkgs.mkShellNoCC.override
  {
    # Override stdenv to change compiler:
    # stdenv = pkgs.clangStdenv;
  }
  {
    name = "Rust";
    nativeBuildInputs =
      (with pkgs; [
        pkg-config
        openssl # Required by openssl-sys
        # wrapGAppsHook4
        # cargo-tauri
        # rustc
      ])
      # Broken on darwin
      ++ lib.optional (!pkgs.stdenv.isDarwin) pkgs.webkitgtk_4_1;
    buildInputs = with pkgs; [
      cargo
      rustc
      # librsvg
      # gtk3
      # pango # Fixes the missing pango error
      # cairo
      # gdk-pixbuf
    ];
    shellHook = ''
      rustc --version && cargo --version
    '';
  }
)
