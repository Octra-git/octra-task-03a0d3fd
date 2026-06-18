{
  description = "Octra project: 03a0d3fd-c12f-4936-8c34-8a1dfb6e0b69 - Нужен hello world на python";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = with pkgs; [
          python3
          python3Packages.pip
          black
          ruff
        ];
        shellHook = ''
          echo "Octra development environment ready"
        '';
      };
      packages.${system}.default = pkgs.stdenv.mkDerivation {
        name = "octra-project-03a0d3fd-c12f-4936-8c34-8a1dfb6e0b69";
        src = ./.;
        nativeBuildInputs = with pkgs; [
          python3
          python3Packages.pip
        ];
        installPhase = ''
          mkdir -p "$out"
          cp -r . "$out/"
        '';
      };
    };
}
