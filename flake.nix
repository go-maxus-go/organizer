{
  description = "Python 3.13 project with numpy";

  inputs = {
    # We use nixpkgs-unstable to ensure access to Python 3.13
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      # Change this to "aarch64-darwin" for Apple Silicon or "x86_64-darwin" for Intel Macs
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};

      # Define our Python environment with numpy
      pythonEnv = pkgs.python313.withPackages (ps: with ps; [
        numpy
      ]);
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = [
          pythonEnv
          pkgs.git
        ];

        shellHook = ''
          echo "Python 3.13 Dev Environment Loaded!"
          python --version
        '';
      };
    };
}