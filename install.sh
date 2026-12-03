#!/bin/sh
set -eu

: "${HOME:?HOME が設定されていません}"
repo_dir=$(CDPATH= cd -P "$(dirname "$0")" && pwd -P)
config_dir=${XDG_CONFIG_HOME:-"$HOME/.config"}
case "$config_dir" in
    /*) ;;
    *) config_dir=$HOME/.config ;;
esac

backup_dir=

install_link() {
    source_path=$repo_dir/$1
    target_dir=$(CDPATH= cd -P "$2" && pwd -P)
    target_path=$target_dir/${source_path##*/}

    if [ ! -e "$source_path" ]; then
        printf '設定ファイルが見つかりません: %s\n' "$source_path" >&2
        return 1
    fi

    if [ "$source_path" = "$target_path" ]; then
        return
    fi
    if [ -L "$target_path" ] && [ "$(readlink "$target_path")" = "$source_path" ]; then
        return
    fi

    backup_path=
    if [ -e "$target_path" ] || [ -L "$target_path" ]; then
        if [ -z "$backup_dir" ]; then
            backup_dir=$(mktemp -d "$HOME/.dotfiles-backup.XXXXXXXX")
            printf 'バックアップ先: %s\n' "$backup_dir"
        fi
        backup_path=$backup_dir/$1
        mkdir -p "${backup_path%/*}"
        mv "$target_path" "$backup_path"
    fi

    if ! ln -s "$source_path" "$target_path"; then
        if [ -n "$backup_path" ] && [ ! -e "$target_path" ] && [ ! -L "$target_path" ]; then
            mv "$backup_path" "$target_path"
        fi
        return 1
    fi
    printf '%s -> %s\n' "$target_path" "$source_path"
}

mkdir -p "$config_dir/niri" "$config_dir/nvim" "$config_dir/sheldon" "$config_dir/waybar" "$config_dir/wezterm"

install_link bash/.bashrc "$HOME"
install_link bash/.bash_profile "$HOME"
install_link niri/config.kdl "$config_dir/niri"
install_link nvim/init.lua "$config_dir/nvim"
install_link nvim/lazy-lock.json "$config_dir/nvim"
install_link nvim/lua "$config_dir/nvim"
install_link sheldon/plugins.toml "$config_dir/sheldon"
install_link waybar/config.jsonc "$config_dir/waybar"
install_link waybar/style.css "$config_dir/waybar"
install_link wezterm/wezterm.lua "$config_dir/wezterm"
install_link wezterm/status_bar.lua "$config_dir/wezterm"
install_link zsh/.zshrc "$HOME"
install_link starship/starship.toml "$config_dir"
