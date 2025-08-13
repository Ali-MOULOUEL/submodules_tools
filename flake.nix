{
  description = "Blabla";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in {
      formatter.${system} = nixpkgs.legacyPackages.${system}.nixfmt;
      packages.${system} = {
        default = pkgs.stdenvNoCC.mkDerivation {
          pname = "select_submodules.sh";
          version = "1.0.0";
          src = self;
          dontUnpack = true;
          nativeBuildInputs = [ pkgs.makeWrapper ];
          installPhase = ''
            mkdir -p $out/bin
            cp $src/select_submodules.sh $out/bin/
            chmod +x $out/bin/*
          '';
        };
      };
    };
}
