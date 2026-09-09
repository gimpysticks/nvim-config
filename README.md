# 💤 nvim-config

Personal Neovim configuration built on top of [LazyVim](https://github.com/LazyVim/LazyVim).

## Requirements

- Neovim **v0.12.x** or newer
- `git`, a [Nerd Font](https://www.nerdfonts.com/), and `ripgrep`/`fd` for full LazyVim functionality
- Optional: `lazygit` for the integrated git UI

## Structure

```
.
├── init.lua                # Entry point; bootstraps lazy.nvim + LazyVim
├── lazyvim.json             # LazyVim install/version metadata and enabled extras
├── lazy-lock.json           # Pinned plugin commit hashes (updated via :Lazy sync)
├── lua/
│   ├── config/               # Core config: options, keymaps, autocmds, lazy.nvim setup
│   └── plugins/               # Custom plugin specs layered on top of LazyVim defaults
├── ftplugin/ and after/      # Filetype-specific overrides
```

## Enabled LazyVim extras

- `lazyvim.plugins.extras.lang.markdown`

## Custom plugins

Beyond the LazyVim defaults, this config adds/customizes:

- **AI assistants**: `antigravity.lua` (see [ANTIGRAVITY.md](ANTIGRAVITY.md)), `chatgpt.lua`, `codex.lua`, `gemini.lua`, `gmn.lua`
- **Editing/UI**: `oil.lua` (file manager), `mini-surround.lua`, `noice.lua`, `snacks.lua`, `kanagawa.lua` (colorscheme)
- **Formatting/LSP**: `conform.lua`, `lsp.lua`, `treesitter-fix.lua`
- **Git**: `lazygit.lua`
- **Notes/wiki**: `vimwiki.lua`, `mkdnflow.lua`

See `lua/plugins/` for individual specs, `lua/config/` for keymaps/options/autocmds, and `ANTIGRAVITY.md` for Antigravity cheat sheet and usage.

## Installation

Clone into your Neovim config directory:

```sh
git clone https://github.com/gimpysticks/nvim-config.git ~/.config/nvim
nvim
```

Plugins will bootstrap automatically on first launch via `lazy.nvim`.

## Updating

```vim
:Lazy sync
```

This updates all plugins (including LazyVim core) and refreshes `lazy-lock.json`, which should be committed afterward to pin the new versions.
