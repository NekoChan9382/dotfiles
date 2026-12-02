# dotfiles

## インストール

このリポジトリをクローンし、リポジトリのルートで実行します。

```sh
sh install.sh
```

スクリプトは、以下の場所にリポジトリ内の設定へのシンボリックリンクを作成します。インストール後もクローンしたディレクトリを同じ場所に置いてください。

| アプリ | 配置先 |
| --- | --- |
| Bash | `~/.bashrc`、`~/.bash_profile` |
| niri | `$XDG_CONFIG_HOME/niri/config.kdl` |
| Neovim | `$XDG_CONFIG_HOME/nvim/` 内の `init.lua`、`lazy-lock.json`、`lua/` |
| Waybar | `$XDG_CONFIG_HOME/waybar/` 内の `config.jsonc`、`style.css` |
| WezTerm | `$XDG_CONFIG_HOME/wezterm/` 内の `wezterm.lua`、`status_bar.lua` |

`XDG_CONFIG_HOME` が未設定、空、または相対パスの場合は `~/.config` を使用します。各アプリは別途インストールしてください。

配置先に既存のファイル、ディレクトリ、または別のリンクがあれば、`~/.dotfiles-backup.XXXXXXXX/` に退避します。バックアップ先は実行時に表示されます。同じ場所から再実行すると、すでに作成済みのリンクはスキップします。

元に戻すには、作成されたシンボリックリンクを削除し、退避した項目を元の場所に移動してください。
