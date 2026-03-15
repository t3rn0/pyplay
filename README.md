# pyplay

A small and simple tool allowing you to quickly edit and run arbitrary Python code in your terminal, the way [Rust Playground](https://play.rust-lang.org/) and [Python Playground](https://python-fiddle.com/) do it in the browser — but from your `$EDITOR`, inside an isolated venv.

Inspired by [rsplay](https://git.sr.ht/~k1nkreet/rsplay).

## Usage

```
pyplay              # create and run a new play
pyplay <name>       # create or open a play by name
pyplay last         # reopen the last play
pyplay add <pkg>    # install packages into the pyplay venv
pyplay view         # browse plays with fzf
pyplay init         # initialize workspace and venv
pyplay clean        # show removal instructions
pyplay help         # show help
```

### Getting started

```sh
# install
make install

# set your editor
export EDITOR=vim   # or nano, code, etc.

# initialize workspace and venv
pyplay init

# start playing
pyplay
```

### Environment variables

| Variable | Default | Description |
|---|---|---|
| `EDITOR` | *(required)* | Editor to open play files with |
| `PYPLAY_DIR` | `~/.pyplay` | Base directory |
| `PYPLAY_WORKSPACE` | `$PYPLAY_DIR/ws` | Workspace directory |
| `PYPLAY_VENV_DIR` | `$PYPLAY_WORKSPACE/.venv` | Venv directory |
| `PYTHON` | `python3` | Python binary |
