#!/usr/bin/env bash

# Nix
if ! command -v nix > /dev/null; then
    sh <(curl --proto '=https' --tlsv1.2 -L https://nixos.org/nix/install) --no-daemon
    . /home/codespace/.nix-profile/etc/profile.d/nix.sh
fi

mkdir -p ~/.config/nix
echo "experimental-features = nix-command flakes" > ~/.config/nix/nix.conf

nix profile add "nixpkgs#direnv"