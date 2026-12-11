# exiftool

## 開発環境

開発環境は Nix flake と direnv で用意します。[Nix](https://nixos.org/)（flakes を有効化）と [direnv](https://direnv.net/) を入れたうえで、リポジトリ直下で一度だけ次を実行してください。

```bash
direnv allow   # direnv を使わない場合は nix develop
```

以降はディレクトリに入るだけで Go と開発ツール（gopls・goimports・golangci-lint・cobra-cli・goreleaser） が使えます。VS Code では [direnv 拡張](https://marketplace.visualstudio.com/items?itemName=mkhl.direnv)を入れると、エディタからも同じ Go を使えます。
