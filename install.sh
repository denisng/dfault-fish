#!/usr/bin/env bash

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"

echo -e "dfault-fish Installation [START]\n"

if [ -d "$CONFIG_DIR/fish" ] && [ ! -L "$CONFIG_DIR/fish" ]; then
    rm -rf -- "$CONFIG_DIR/fish"
fi
ln -sfnv "$SCRIPT_DIR" "$CONFIG_DIR/fish"

short_host="$(hostname -s)"
case "${short_host,,}" in
    *)
        role="unknown"
        echo "Unrecognized host: $short_host" >&2
        ;;
esac

echo -e "\ndfault-fish Installation [END]"
