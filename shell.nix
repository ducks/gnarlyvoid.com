{ pkgs ? import (builtins.fetchTarball {
    # Match the Zola release used by GitHub Pages.
    url = "https://github.com/NixOS/nixpkgs/archive/d5cc6833999746cffdfe0598f7bc801a57b887a9.tar.gz";
    sha256 = "sha256-Wpz/7x/YWnDIBu7yj6ixe8j6fIMsidd9Y+o1PqPF3iM=";
  }) {} }:

assert pkgs.lib.assertMsg (pkgs.zola.version == "0.23.6")
  "This site uses Zola 0.23.6, matching GitHub Pages.";

pkgs.mkShell {
  buildInputs = with pkgs; [
    zola
  ];

  shellHook = ''
    echo "Gnarly Void development environment"
    echo "Zola version: $(zola --version)"
    echo ""
    echo "Available commands:"
    echo "  make void   - Create a new void"
    echo "  make serve  - Start local development server"
    echo "  make build  - Build the site"
    echo "  make clean  - Clean build artifacts"
  '';
}
