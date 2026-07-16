{
  inputs = {
    flake-utils.url = "github:numtide/flake-utils";
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    zig = {
      url = "github:mitchellh/zig-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-utils.follows = "flake-utils";
    };
  };

  outputs = inputs:
    inputs.flake-utils.lib.eachSystem [ "x86_64-linux" ] (system:
      let
        pkgs = import inputs.nixpkgs {
          inherit system;
          overlays = [
          ];
        };
      in {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            pkgs.pkgsCross.riscv64-embedded.stdenv.cc
            libllvm
            inputs.zig.packages.${pkgs.system}.master
            zls
          ];
        };
      }
    );
}
