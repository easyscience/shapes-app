#!/bin/sh
# SPDX-FileCopyrightText: 2026 EasyScience contributors <https://github.com/easyscience>
# SPDX-License-Identifier: BSD-3-Clause
# Downloads the EasyShapes installer for this system and starts it.
set -eu

version='@VERSION@'
base="https://github.com/easyscience/shapes-app/releases/download/v$version"
temp=$(mktemp -d)
trap 'rm -rf "$temp"' EXIT

case "$(uname -s)-$(uname -m)" in
    Darwin-arm64)
        name="EasyShapes-$version-macos-arm64"
        curl -fL --progress-bar -o "$temp/$name.dmg" "$base/$name.dmg"
        hdiutil attach -nobrowse -mountpoint "$temp/volume" "$temp/$name.dmg" > /dev/null
        open -W "$temp/volume/$name.app"
        hdiutil detach "$temp/volume" > /dev/null
        ;;
    Linux-x86_64)
        if ! command -v unzip > /dev/null; then
            echo 'Please install unzip first: sudo apt install unzip' >&2
            exit 1
        fi
        name="EasyShapes-$version-linux-x86_64"
        curl -fL --progress-bar -o "$temp/$name.zip" "$base/$name.zip"
        unzip -q "$temp/$name.zip" -d "$temp"
        chmod +x "$temp/$name.run"
        "$temp/$name.run"
        ;;
    *)
        echo "EasyShapes has no installer for $(uname -s) on $(uname -m)." >&2
        exit 1
        ;;
esac
