{
  description = "Herramientas de desarrollo de codenautas";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      apps.${system}.start = {
        type = "app";
        program = "${pkgs.writeShellApplication {
          name = "start";
          runtimeInputs = [ pkgs.coreutils pkgs.gnused ];
          text = builtins.readFile ./start-dev-instance;
        }}/bin/start";
      };
    };
}
