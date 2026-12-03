# nvim-config

My Neovim setup, built on [LazyVim](https://lazyvim.github.io) with plugins managed by
[lazy.nvim](https://github.com/folke/lazy.nvim). Tuned for C/C++ (clangd, LLVM IR), Fortran
(MFC `.fpp`), and Python.

## Install on a new machine

```sh
# back up anything already there
mv ~/.config/nvim{,.bak} 2>/dev/null
mv ~/.local/share/nvim{,.bak} 2>/dev/null
mv ~/.local/state/nvim{,.bak} 2>/dev/null
mv ~/.cache/nvim{,.bak} 2>/dev/null

git clone https://github.com/Cowsreal/nvim-config.git ~/.config/nvim
nvim   # lazy.nvim bootstraps itself and installs everything
```

`lazy-lock.json` pins every plugin to the commit used here, so a fresh install matches this
machine. Inside nvim, `:Lazy restore` re-syncs to the lockfile and `:Lazy update` moves to the
latest versions (commit the new lockfile afterwards).

## Requirements

- Neovim >= 0.11
- git, a C compiler (for tree-sitter parsers), `curl`
- [ripgrep](https://github.com/BurntSushi/ripgrep) and [fd](https://github.com/sharkdp/fd) for the pickers
- A [Nerd Font](https://www.nerdfonts.com) in the terminal
- A terminal that supports OSC 52 (clipboard goes through it, which also works over SSH)
- `clangd` on `PATH` (Mason installs it if missing)
- `ANTHROPIC_API_KEY` set in the environment, for Avante

## Layout

| Path | What it does |
| --- | --- |
| `lua/config/options.lua` | 3-space indent, wrap, `.fpp` as Fortran, OSC 52 clipboard |
| `lua/config/lazy.lua` | lazy.nvim bootstrap; imports LazyVim, the clangd extra, and `lua/plugins/` |
| `lazyvim.json` | LazyVim extras turned on (`ai.avante`, `lang.python`) |
| `lua/plugins/colorscheme.lua` | catppuccin (mocha) |
| `lua/plugins/lsp.lua` | clangd flags and fallback style (3-space, Allman) |
| `lua/plugins/llvm.lua` | `.ll` as LLVM IR, tree-sitter `llvm` parser |
| `lua/plugins/avante.lua` | Avante pointed at Claude |
| `lua/plugins/snacks.lua` | explorer shows hidden and git-ignored files |
| `ftplugin/` | per-language indent (C++ 3 spaces, Fortran 4 spaces) |
| `lua/keylog.lua` | optional keystroke logger: `:KeylogStart`, `:KeylogStop`, `:KeylogStatus` |
