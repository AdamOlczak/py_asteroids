{
  pkgs ? import <nixpkgs> { },
}:
pkgs.mkShellNoCC {
  packages = with pkgs; [
    bootdev-cli
    git
    gnupg
    uv
    # (python313.withPackages (ps: with ps; [ pygame ]))
  ];
}
