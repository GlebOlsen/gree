# gree

Draws a directory as a graph that fits your terminal: root in the middle, folders branching out to both sides.

![gree on a small folder](assets/gree_showcase_small.png)

A bigger folder:

![gree on a big folder](assets/gree_showcase.png)

## Install

Linux:

```sh
curl -fsSL https://raw.githubusercontent.com/GlebOlsen/gree/main/install.sh | sh
```

Installs to `~/.local/bin` (override with `GREE_DIR`).

macOS and Windows: download the binary from [releases](https://github.com/GlebOlsen/gree/releases).

From source (needs [Nim](https://nim-lang.org)):

```sh
nim c -d:release gree.nim
```

## Usage

```sh
gree [flags] [dir]
```

| Flag | Effect |
|------|--------|
| `-l` `-r` | root on the left or right instead of the middle |
| `-t` `-b` | folders align to their first or last child |
| `-d` `-dd` | dense layout, `-dd` also packs files on shared rows |
| `-a` | include dotfiles |
| `-D` | folders only |
| `-x pat` | exclude names at any depth, e.g. `-x .git,node_modules` or `-x '*.o'` (`*` and `?` are wildcards) |
| `-p` | plain, no emoji |
| `-I` | file type icons (needs a [Nerd Font](https://www.nerdfonts.com)) |
| `-B` | bold, thicker branch lines |
| `-c` `-C` | force color or turn it off (`NO_COLOR` is honored) |
| `-u` | unlimited height, for piping into `less` |
| `-L n` | scan `n` levels deep (default 8) |

`gree -h` lists everything.
