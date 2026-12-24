#!/bin/sh
set -eu

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

output_path="$HOME/Music/YouTube/Dance-Progressive-Trance"

mkdir -p -- "$output_path"

playlist_json="$output_path/${output_path##*/}.json"
playlist_url='https://www.youtube.com/playlist?list=PLHSzgYxER1GDzOFMOePYa1qmLN-I9Utjo'

"$script_dir/playlist.sh" "$playlist_url" "$playlist_json"

if [ "${1-}" = --playlist-only ]; then
    exit 0
fi

url_list=$(mktemp "${TMPDIR:-/tmp}/dance-progressive-trance.XXXXXX")
trap 'rm -f -- "$url_list"' EXIT
trap 'exit 1' HUP INT TERM

"${PYTHON:-python3}" - "$playlist_json" > "$url_list" <<'PY'
import json
import sys

with open(sys.argv[1], encoding='utf-8') as playlist_file:
    playlist = json.load(playlist_file)

for entry in playlist['entries']:
    if entry and entry.get('url'):
        print(entry['url'])
PY

if [ ! -s "$url_list" ]; then
    printf 'No video URLs found in %s\n' "$playlist_json" >&2
    exit 1
fi

"$script_dir/download.sh" \
    --no-overwrites \
    --paths "$output_path" \
    --batch-file "$url_list" \
    "$@"
