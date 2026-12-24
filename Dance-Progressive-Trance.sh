#!/bin/sh
set -eu

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

output_path="$HOME/Music/YouTube/Dance-Progressive-Trance"
playlist_url='https://www.youtube.com/playlist?list=PLHSzgYxER1GDzOFMOePYa1qmLN-I9Utjo'
mkdir -p -- "$output_path"

"$script_dir/playlist.sh" "$playlist_url" "$output_path/playlist.json"

"$script_dir/download.sh" \
    --paths "$output_path" \
    "$@" "$playlist_url"
