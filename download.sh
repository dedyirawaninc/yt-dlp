#!/bin/sh

if [ "$#" -eq 0 ]; then
    printf 'Usage: %s [yt-dlp options] PLAYLIST_URL [PLAYLIST_URL ...]\n' "${0##*/}" >&2
    exit 2
fi

exec "$(dirname "$0")/yt-dlp.sh" --yes-playlist \
    -t sleep \
    --output '%(artist&{} - |)s%(title)s.%(ext)s' \
    --format '141/bestaudio[ext=m4a]/bestaudio/best' \
    --js-runtimes node "$@"
