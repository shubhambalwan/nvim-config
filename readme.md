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

| Theme | Background | Text and accents |
|---|---|---|
| `moss` | `#171A17` | $\color{#CED2C8}\blacksquare \color{#B68E88}\blacksquare \color{#B9A58E}\blacksquare \color{#C1C3AC}\blacksquare \color{#A5B39A}\blacksquare \color{#91A9A1}\blacksquare \color{#A99BAA}\blacksquare$ |
| `dusk` | `#19181B` | $\color{#D2CDD2}\blacksquare \color{#C5A0A5}\blacksquare \color{#B6A797}\blacksquare \color{#C5B6BE}\blacksquare \color{#A7AA9A}\blacksquare \color{#9CA4B4}\blacksquare \color{#A99BAA}\blacksquare$ |
| `slate` | `#171A1D` | $\color{#CBD2D7}\blacksquare \color{#B69A9A}\blacksquare \color{#B2A99A}\blacksquare \color{#B8C1C4}\blacksquare \color{#96A9A9}\blacksquare \color{#91A4B9}\blacksquare \color{#A5A1B5}\blacksquare$ |
| `paperless` | `#191919` | $\color{#D5D2CA}\blacksquare \color{#B99B91}\blacksquare \color{#B8A28F}\blacksquare \color{#C6BFB0}\blacksquare \color{#A9ADA1}\blacksquare \color{#A0A7A8}\blacksquare \color{#B0A3AD}\blacksquare$ |
| `obsidian` | `#141516` | $\color{#C9CCCD}\blacksquare \color{#B59A96}\blacksquare \color{#A99F96}\blacksquare \color{#B5B9B8}\blacksquare \color{#98A7A3}\blacksquare \color{#9AA4B0}\blacksquare \color{#A49BA8}\blacksquare$ |
| `cinder` | `#1A1717` | $\color{#D1C8C5}\blacksquare \color{#C2AAA3}\blacksquare \color{#B69A85}\blacksquare \color{#C2AAA3}\blacksquare \color{#A5A69B}\blacksquare \color{#9BA6A5}\blacksquare \color{#AE969F}\blacksquare$ |
| `ember` | `#101111` | $\color{#E9D8CB}\blacksquare \color{#C58C83}\blacksquare \color{#D49A68}\blacksquare \color{#D5B77A}\blacksquare \color{#A9B18A}\blacksquare \color{#8EAAA3}\blacksquare \color{#91A9B5}\blacksquare$ |
| `dms` | dynamic | Follows your desktop theme |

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
