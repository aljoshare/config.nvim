<div align="center">

# config.nvim

![Neovim](https://img.shields.io/badge/Neovim-0.12+-57A143?logo=neovim&logoColor=white)
![OS](https://img.shields.io/badge/OS-Linux%20%7C%20macOS-0078D4)
![Theme](https://img.shields.io/badge/Theme-Catppuccin%20Mocha-cba6f7)

My Neovim configuration for Linux and macOS.

</div>

## Plugins

- [lazy.nvim](https://github.com/folke/lazy.nvim): package manager using a modular `lua/plugins/*.lua` layout.
- [Catppuccin Mocha](https://github.com/catppuccin/nvim): color scheme with [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) statusline integration.
- [blink.cmp](https://github.com/saghen/blink.cmp): autocompletion with snippets provided by [friendly-snippets](https://github.com/rafamadriz/friendly-snippets).
- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) and [mason.nvim](https://github.com/williamboman/mason.nvim): LSP client configuration and automatic language server installation.
- [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter): syntax highlighting and indentation.
- [oil.nvim](https://github.com/stevearc/oil.nvim): file manager that lets you edit directory structures like a normal buffer.
- [harpoon](https://github.com/ThePrimeagen/harpoon) (harpoon2): quick buffer navigation for active files.
- [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim): fuzzy finder with optional fzf-native sorting.
- [conform.nvim](https://github.com/stevearc/conform.nvim): formatting on save with LSP fallback.
- [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim): git status signs, hunk staging, and blame.
- [which-key.nvim](https://github.com/folke/which-key.nvim): popup showing available keybindings as you type.

## Supported languages

- Rust (`rust_analyzer`, `rustfmt`)
- Go (`gopls`, `goimports`, `gofmt`)
- Python (`pyright`, `ruff`)
- Lua (`lua_ls`, `stylua`)
- Shell (`bashls`, `shfmt`)
- YAML and JSON (`yamlls`, `jsonls`, `prettierd` / `prettier`)
- Markdown (`marksman`, `prettierd` / `prettier`)

## Directory structure

```
.
├── init.lua
└── lua
    ├── config
    │   ├── autocmds.lua    # Yank highlight, window resizing, cursor position
    │   ├── keymaps.lua     # Window movement and navigation
    │   ├── lazy.lua        # Lazy bootstrap and setup
    │   └── options.lua     # Neovim settings
    └── plugins
        ├── colorscheme.lua # Catppuccin theme
        ├── completion.lua  # Blink.cmp configuration
        ├── formatting.lua  # Conform formatters
        ├── git.lua         # Gitsigns configuration
        ├── lsp.lua         # Mason and LSP setups
        ├── navigation.lua  # Oil and Harpoon
        ├── telescope.lua   # Telescope picker
        ├── treesitter.lua  # Treesitter parsers
        └── ui.lua          # Which-key and Lualine
```

## Keymaps

The leader key is `Space`.

### Navigation and files

| Keymap | Description |
|---|---|
| `-` | Open parent directory with Oil |
| `<leader>-` | Open parent directory in floating window |
| `<leader>ha` | Add file to Harpoon |
| `<leader>hh` | Open Harpoon menu |
| `<leader>1` - `<leader>4` | Select Harpoon buffer 1-4 |
| `<C-S-P>` / `<C-S-N>` | Previous / Next Harpoon buffer |
| `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` | Move to left / lower / upper / right split |

### Search (Telescope)

| Keymap | Description |
|---|---|
| `<leader>ff` / `<leader><Space>` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fb` | Open buffers |
| `<leader>fh` | Help tags |
| `<leader>fo` | Recent files |
| `<leader>fd` | Workspace diagnostics |

### LSP and code

| Keymap | Description |
|---|---|
| `gd` | Go to definition |
| `gr` | Go to references |
| `gI` | Go to implementation |
| `K` | Hover documentation |
| `<C-k>` | Signature documentation |
| `<leader>cr` | Rename symbol |
| `<leader>ca` | Code action |
| `<leader>cf` | Format file or range (`:FormatToggle` toggles format on save) |
| `[d` / `]d` | Previous / Next diagnostic |
| `<leader>e` | Open diagnostic float |

### Git

| Keymap | Description |
|---|---|
| `]c` / `[c` | Next / Previous git hunk |
| `<leader>hs` | Stage hunk (also works in visual mode) |
| `<leader>hr` | Reset hunk (also works in visual mode) |
| `<leader>hp` | Preview hunk |
| `<leader>hb` | Blame line |
| `<leader>tb` | Toggle inline blame |
| `<leader>hd` | Diff this file |

## Requirements and installation

Requirements:
- Neovim 0.12+ (0.13 or newer recommended; nvim-treesitter `main` requires this)
- `tree-sitter` CLI 0.26.1+ (not installed via npm), plus `curl` and `tar` (needed to download and compile parsers)
- Git
- A C compiler and `make` (optional, for telescope-fzf-native)
- A Nerd Font (e.g. JetBrains Mono)

### Install with Taskfile

If you have [go-task](https://taskfile.dev/) installed:

```bash
git clone https://github.com/aljoshare/config.nvim.git
cd config.nvim

# Linux
task install:linux

# macOS
task install:macos
```

The task checks dependencies (installing missing ones with Homebrew on macOS), backs up any existing `~/.config/nvim`, links this repository into place, and syncs plugins headlessly.

### Manual install

Clone this repository into your Neovim config directory:

```bash
git clone https://github.com/aljoshare/config.nvim.git ~/.config/nvim
```

Then open Neovim:

```bash
nvim
```

lazy.nvim will download and configure all plugins on first launch, and Mason will install the language servers.
