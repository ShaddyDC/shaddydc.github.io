{
  description = "shaddy.dev website";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem
      (system:
        let
          pkgs = import nixpkgs { inherit system; };
          buildInputs = with pkgs; [
            hugo
            dart-sass
          ];
        in
        with pkgs;
        {
          devShells.default = stdenv.mkDerivation {
            buildInputs = buildInputs;
            name = "hugo env";
          };
        }
      );
}
