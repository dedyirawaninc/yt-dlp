#!/bin/sh
set -eu

if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
    printf 'Usage: %s PLAYLIST_URL [OUTPUT.json]\n' "$0" >&2
    exit 2
fi

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
output=${2-playlist.json}

if [ -z "$output" ] || [ -d "$output" ]; then
    printf 'Expected a JSON output file path.\n' >&2
    exit 2
fi

case "$output" in
    /*) ;;
    *) output=./$output ;;
esac

yt_dlp=$script_dir/yt-dlp
if [ ! -x "$yt_dlp" ]; then
    yt_dlp=$script_dir/yt-dlp.sh
fi

chrome_profile=${CHROME_PROFILE:-"$HOME/Library/Application Support/Google/Chrome Canary/Default"}

temp_output=$(mktemp "${output}.tmp.XXXXXX")
trap 'rm -f -- "$temp_output"' EXIT
trap 'exit 1' HUP INT TERM

"$yt_dlp" --ignore-config --cookies-from-browser "chrome:$chrome_profile" \
    --yes-playlist --flat-playlist --skip-download --dump-single-json -- "$1" > "$temp_output"

"${PYTHON:-python3}" "$script_dir/format_playlist_json.py" "$temp_output"

mv -f -- "$temp_output" "$output"
printf 'Saved playlist to %s\n' "$output"
