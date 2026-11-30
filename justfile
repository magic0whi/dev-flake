set shell := ["zsh", "-c"]

# Shared inputs (nixpkgs, flake-parts, treefmt-nix) are resolved from meta-flake.
# Override with META_FLAKE=path:/path/to/meta-flake before the meta repo is pushed.
meta_flake := env_var_or_default("META_FLAKE", "git+https://git.proteus.eu.org/proteus/meta-flake")

default:
    @just --list

# Update all inputs (shared inputs come from meta-flake)
up:
    nix flake update --inputs-from {{ meta_flake }}

# Update specific input(s), e.g. `just upp nixpkgs`
upp +input:
    nix flake update --inputs-from {{ meta_flake }} {{ input }}
