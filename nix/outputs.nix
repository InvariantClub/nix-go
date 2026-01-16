{ inputs, ... }:
with inputs; {
  perSystem =
    { lib
    , system
    , ...
    }:
    let
      pkgs = import nixpkgs { inherit system; };
      appVersion = builtins.readFile ../VERSION;
    in
    {
      packages.default = pkgs.buildGoModule {
        pname = "hello";
        version = appVersion;
        vendorHash = null;
        src = lib.cleanSource ../.;
      };

      devShells.default = pkgs.mkShell {
        packages = with pkgs; [
          go
          gopls
        ];
      };
    };
}
