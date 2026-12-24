# Working in this checkout

This guide is for local work explicitly requested by the checkout owner. Upstream yt-dlp forbids AI-assisted contributions, including issues, patches, pull requests, reviews, and translations. See [CONTRIBUTING.md](CONTRIBUTING.md#no-ai--no-llm-policy) and [the upstream policy notice](.NO_AI/README.md).

## Source map

- `python -m yt_dlp` enters through `yt_dlp/__main__.py`. The CLI in `yt_dlp/__init__.py` translates arguments into `YoutubeDL` parameters. Option definitions and config parsing live in `yt_dlp/options.py`.
- `yt_dlp/YoutubeDL.py` is the Python API and orchestrates extraction, playlist and URL results, format selection, downloads, and postprocessing. Start with `extract_info`, `process_ie_result`, or `process_info` depending on where the behavior occurs.
- `yt_dlp/extractor/` contains site-specific `InfoExtractor` subclasses. The base class in `common.py` documents result dictionaries and provides shared extraction helpers. New extractors are registered in `_extractors.py`. YouTube extractors are split by URL type under `extractor/youtube/`.
- `yt_dlp/downloader/` selects a downloader by protocol, while `yt_dlp/networking/` implements request handlers. `yt_dlp/postprocessor/` handles operations such as merging, remuxing, and embedding metadata.
- Shared parsing and traversal helpers live in `yt_dlp/utils/`. Tests live in `test/`, with fixtures under `test/testdata/`. Build and generation scripts live in `devscripts/`, with targets in `Makefile`.

## Making changes

- Python 3.11 is the minimum supported version. Use the dependency groups, Ruff settings, and pytest settings in `pyproject.toml`.
- Keep site-specific behavior in the relevant extractor. Consult `InfoExtractor` for existing parsing and download helpers and the expected result fields before adding new logic.
- For extractor cases, use the class's `_TESTS` entries. For URL routing, downloader, networking, and postprocessor changes, start with the corresponding tests in `test/`.
- Change generator inputs for generated artifacts. The Makefile invokes `devscripts/make_lazy_extractors.py` for the lazy extractor registry and `devscripts/make_supportedsites.py` for the supported-sites list.

## Verification

Run commands from the repository root.

- `python -m yt_dlp --help` checks the local CLI entry point.
- `python -m pytest -Werror test/test_YoutubeDL.py` runs the core API tests. Substitute the test file that covers the change.
- `make offlinetest` runs lint and formatting checks and excludes pytest cases marked `download`.
- `hatch test YourExtractor` runs a named extractor test. Use `YourExtractor_all` for all cases for that extractor. Live cases depend on the remote site's availability and access requirements.
- `hatch fmt --check` checks lint and formatting. `make test` runs the full pytest suite and code checks.
