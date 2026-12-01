set shell := ["zsh", "-c"]

default:
    @just --list

# Open a nix shell with the flake
repl:
    nix repl -f flake:nixpkgs

# Update all inputs
up:
    nix flake update

# Update specific input(s), e.g. `just upp nixpkgs`
upp +input:
    nix flake update {{ input }}
