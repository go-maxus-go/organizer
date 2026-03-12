{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          # Build System
          bazelisk

          # Backend
          go_1_24

          # Frontend (Linux Desktop)
          flutter
          cmake
          ninja
          pkg-config
          gtk3
          pcre
          libepoxy
          libdatrie
          libthai
          libselinux
          libsepol
          util-linux # for libmount
          at-spi2-core
          dbus
          xorg.libXdmcp
          xorg.libXtst
        ];

        shellHook = ''
          echo "Developing for Linux Desktop (No Android SDK)"
        '';
      };
    };
}