# gree - a horizontal directory tree for the terminal

gree is a `tree` alternative that draws a directory as a graph sized to your terminal: the root sits in the middle and folders branch out to both sides, so a whole project fits on one screen instead of scrolling past.

![gree drawing a small folder as a horizontal tree, root in the middle and folders branching left and right](assets/gree_showcase_small.png)

A bigger folder:

![gree drawing a large project folder as a graph that fills the terminal window](assets/gree_showcase.png)

## gree vs tree

The same folder, first with `tree -L 2`:

```text
.
├── assets
│   └── demo.png
├── docs
│   ├── flags.md
│   └── usage.md
├── gree.nimble
├── LICENSE
├── README.md
├── src
│   ├── layout
│   ├── main.nim
│   └── scan
└── tests
    ├── layout_test.nim
    └── scan_test.nim
```

Then with `gree -pi -L 2`:

```text
demo.png───assets/─┐
flags.md─┬───docs/─┤            ┌─tests/──────┬─layout_test.nim
usage.md─┘         ├─gree-demo/─┤             └─scan_test.nim
 layout/─┐         │            ├─gree.nimble
   scan/─┼────src/─┘            ├─LICENSE
main.nim─┘                      └─README.md
```

16 lines become 6. `tree`, `eza --tree` and `erdtree` print one indented line per entry, so the output grows with the folder. gree uses the width of the terminal as well, and when a folder is too big for the screen it leaves entries out and tells you how many, rather than scrolling.

| | Layout | Output height |
|---|---|---|
| `gree` | horizontal, root centered, branches on both sides | fits the terminal |
| `tree` | vertical, indented | one line per entry |
| `eza --tree` | vertical, indented | one line per entry |
| `erdtree` | vertical, indented | one line per entry |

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

A quick two-level overview of a project, folders only, skipping dependencies:

```sh
gree -D -L 2 -x .git,node_modules .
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
