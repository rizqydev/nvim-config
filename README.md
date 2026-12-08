# Neovim Config

A lightweight, modular, and fast Neovim configuration built with [lazy.nvim](https://github.com/folke/lazy.nvim).

## Features

- **Package Manager:** [lazy.nvim](https://github.com/folke/lazy.nvim) for fast, lazy-loaded plugin management.
- **LSP & Mason:** Automated server management via `mason.nvim` and `mason-lspconfig.nvim` (`ts_ls`, `eslint`, `jsonls`, `html`, `cssls`, `lua_ls`).
- **Completion:** Blazing fast auto-completion using `blink.cmp`.
- **Syntax Highlighting:** Robust tree-sitter integration.
- **Fuzzy Finding:** `telescope.nvim` for fast file navigation, searching, and diagnostics.
- **UI & Theme:** `tokyonight.nvim`, `lualine.nvim`, `gitsigns.nvim`, `which-key.nvim`, context-aware commenting via `nvim-ts-context-commentstring`, and `lazygit.nvim` integration.

---

## Directory Structure

```text
nvim/
├── init.lua
└── lua/
    ├── config/
    │   ├── keymaps.lua
    │   ├── lazy.lua
    │   └── options.lua
    └── plugins/
        ├── colorscheme.lua
        ├── comment.lua
        ├── completion.lua
        ├── lazygit.lua
        ├── lsp.lua
        ├── telescope.lua
        ├── treesitter.lua
        └── ui.lua
```

---

## Key Mappings

| Keybinding | Mode | Description |
|------------|------|-------------|
| `<leader>pv` | Normal | File explorer (`Ex`) |
| `<leader>w` | Normal | Save file |
| `<leader>/` | Normal / Visual | Toggle comment |
| `<leader>gg` | Normal | Open LazyGit |
| `<Esc>` | Normal | Clear search highlight |
| `<leader>ff` | Normal | Telescope: Find files |
| `<leader>fg` | Normal | Telescope: Live grep |
| `<leader>fb` | Normal | Telescope: Buffers |
| `<leader>fh` | Normal | Telescope: Help tags |
| `<leader>fr` | Normal | Telescope: LSP references |
| `<leader>fd` | Normal | Telescope: Diagnostics |
| `gd` | Normal | Go to definition |
| `gD` | Normal | Go to declaration |
| `gi` | Normal | Go to implementation |
| `<C-h/j/k/l>` | Normal | Window navigation |

---

## Requirements

- Neovim >= 0.10.0
- Git
- A Nerd Font (for statusline/icons)
- `gcc` or a working C compiler (for tree-sitter parsers)
- Ripgrep (`ripgrep`) for Telescope live grep

---

## Installation

Clone this repository into your Neovim config directory:

### Linux / macOS
```bash
git clone https://github.com/YOUR_USERNAME/nvim ~/.config/nvim
nvim
```

### Windows (PowerShell)
```powershell
git clone https://github.com/YOUR_USERNAME/nvim $env:LOCALAPPDATA\nvim
nvim
```
