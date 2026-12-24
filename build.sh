#!/bin/sh
set -eu

cd "$(dirname "$0")"

# Generate the extractor registry before Make expands the archive's file list.
make -B lazy-extractors
make -B yt-dlp

./yt-dlp --ignore-config --version
