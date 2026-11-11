# nvimconfig

A small Neovim and Alacritty setup. About 230 lines of Lua, no distribution underneath.

## Neovim

| | |
|:--|:--|
| Plugin manager | [lazy.nvim](https://github.com/folke/lazy.nvim), versions pinned in `lazy-lock.json` |
| LSP | `clangd`, `pyright`, `ts_ls` through `vim.lsp.enable` |
| Completion | nvim-cmp with LuaSnip and friendly-snippets |
| Syntax | nvim-treesitter |
| Search | fzf.vim |
| LaTeX | vimtex, compiled with `latexmk -xelatex`, viewed in zathura |
| Theme | vscode.nvim |

### Keys

Leader is `space`.

| Keys | Action |
|:--|:--|
| `<leader>p` | fuzzy-find git files |
| `<leader>P` | fuzzy-find all files |
| `<leader>r` | save, then build and run the current file in a split (C, C++, Java, Python, JavaScript) |

## Alacritty

Catppuccin Mocha, JetBrainsMono Nerd Font, buttonless window. The palette is in `alacritty/catppuccin-mocha.toml`.

## Install

```sh
git clone https://github.com/michaelpeters-dev/nvimconfig
ln -s "$PWD/nvimconfig/nvim" ~/.config/nvim
ln -s "$PWD/nvimconfig/alacritty" ~/.config/alacritty
```

Needs Neovim 0.11 or newer. Plugins install on first launch.

The rest of the desktop is in [dotfiles](https://github.com/michaelpeters-dev/dotfiles).
