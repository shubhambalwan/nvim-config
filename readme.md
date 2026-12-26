# Neovim Rice

**Neovim rice built on LazyVim and DMS Matugen.**

<img src="preview/dashboard.png" width="800" />

## Installation

```bash
mv ~/.config/nvim ~/.config/nvim.backup
git clone https://github.com/shubhambalwan/nvim.git ~/.config/nvim
nvim
```

## Custom ASCII Header

Replace `ascii/header.txt` with your own ASCII art. It will automatically appear on the dashboard.

## Themes

![Theme Palettes](preview/colorscheme.png)

Available colorschemes: `dms`, `moss`, `dusk`, `slate`, `paperless`, `obsidian`, `cinder`, `ember`.

### Changing Themes

Press `<leader>ut` to open the theme picker. Your selection is saved in `theme.txt` and restored on the next launch.

To switch for the current session only:

```vim
:colorscheme ember
```

The cursor color follows the active theme.

### DMS Theme

The `dms` theme uses DMS Matugen for dynamic colors, so Neovim follows your desktop theme. The dashboard header also uses the DMS primary color.

It requires DankMaterialShell and Matugen.

## Structure

```text
.
├── ascii
│   └── header.txt
├── colors
│   ├── cinder.lua
│   ├── dms.lua
│   ├── dusk.lua
│   ├── ember.lua
│   ├── moss.lua
│   ├── obsidian.lua
│   ├── paperless.lua
│   └── slate.lua
├── init.lua
├── lazy-lock.json
├── lazyvim.json
├── lua
│   ├── config
│   │   ├── autocmds.lua
│   │   ├── keymaps.lua
│   │   ├── lazy.lua
│   │   └── theme.lua
│   ├── lualine
│   │   └── themes
│   │       └── dms.lua
│   ├── plugins
│   │   ├── colorscheme.lua
│   │   ├── dashboard.lua
│   │   └── no-italics.lua
│   └── themes
│       └── palettes.lua
├── preview
│   ├── colorscheme.png
│   └── dashboard.png
├── readme.md
└── theme.txt
```
