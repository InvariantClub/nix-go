{ inputs, ... }:
{
  imports = [ inputs.treefmt-nix.flakeModule ];
  perSystem =
    { pkgs, lib, ... }:
    {
      treefmt = {
        programs.gofmt.enable = true;
        # Nix
        programs.nixpkgs-fmt.enable = true;
      };
    };
}
