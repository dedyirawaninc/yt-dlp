# Local commands

Run these examples from the repository root.

## Dance-Progressive-Trance playlist

Export the playlist JSON and skip downloads.

```sh
./Dance-Progressive-Trance.sh --playlist-only
```

The JSON is saved to `~/Music/YouTube/Dance-Progressive-Trance/Dance-Progressive-Trance.json`.

Export the playlist and preview what the download step would select.

```sh
./Dance-Progressive-Trance.sh --simulate
```

## Export another playlist

Replace the example URL with your playlist URL. With one argument, the script writes `playlist.json` in the current directory. A second argument sets the output path.

```sh
playlist_url='https://www.youtube.com/playlist?list=YOUR_PLAYLIST_ID'
./playlist.sh "$playlist_url"
./playlist.sh "$playlist_url" "$HOME/Music/YouTube/My Playlist.json"
```

Set `CHROME_PROFILE` to use a different Chrome profile directory. The default is the Chrome Canary `Default` profile.

```sh
CHROME_PROFILE="$HOME/Library/Application Support/Google/Chrome/Default" \
    ./playlist.sh "$playlist_url"
```

## Download authorized media

Preview the selected formats with `--simulate`. To download media you have permission to save, omit that flag.

```sh
mkdir -p "$HOME/Music/YouTube"
./download.sh --simulate --paths "$HOME/Music/YouTube" "$playlist_url"
```

## Run or build the local CLI

```sh
./yt-dlp.sh --help
python3 -m yt_dlp --help
./build.sh
./yt-dlp --ignore-config --version
```
