{
  description = "exiftool の開発環境";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = { nixpkgs, ... }:
    let
      systems = [ "aarch64-darwin" "x86_64-darwin" "aarch64-linux" "x86_64-linux" ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = with pkgs; [
            # Go ツールチェーン（go.mod の go 1.23 以上を満たす最新版）
            go
            cobra-cli
            # リリース（.goreleaser.yaml）
            goreleaser
            gopls
            gotools # goimports
            golangci-lint
            git
          ];
        };
      });
    };
}
