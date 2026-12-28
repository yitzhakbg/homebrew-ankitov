# homebrew-ankitov

Homebrew tap for [AnkiTov](https://ankitov.com) — self-hosted multi-user Anki
for schools. AnkiTov runs in the browser; this installs the server on macOS.

## Install

```sh
brew install yitzhakbg/ankitov/ankitov
```

**Note:** the first install compiles the Rust backend from source (roughly
15–30 minutes depending on your Mac). Subsequent upgrades recompile only what
changed.

## Usage

```sh
ankitov start      # start in background, opens http://localhost:5150
ankitov run        # foreground (Ctrl-C stops)
ankitov classroom  # bind to LAN for student join
ankitov stop       # stop background instance
```

Data directory: `~/Library/Application Support/AnkiTov`
(override with `ANKITOV_DATA_DIR`, port with `ANKITOV_PORT`).

## For maintainers

Each AnkiTov release: bump `url` to the new tag tarball + update `sha256`
(`shasum -a 256` of `https://github.com/yitzhakbg/AnkiTov/archive/refs/tags/vX.Y.Z.tar.gz`),
then `brew audit --strict` + a real `brew install --build-from-source` before
pushing.