local M = {}

local palettes = {
	moss = {
		bg = "#171A17",
		surface = "#222821",
		line = "#30382F",
		muted = "#798276",
		fg = "#CED2C8",
		bright = "#E0E3D9",
		red = "#B68E88",
		orange = "#B9A58E",
		yellow = "#C1C3AC",
		green = "#A5B39A",
		cyan = "#91A9A1",
		blue = "#91A9A1",
		purple = "#A99BAA",
		brown = "#A88F7B",
	},

	dusk = {
		bg = "#19181B",
		surface = "#252228",
		line = "#343039",
		muted = "#817984",
		fg = "#D2CDD2",
		bright = "#E4DEE4",
		red = "#C5A0A5",
		orange = "#B6A797",
		yellow = "#C5B6BE",
		green = "#A7AA9A",
		cyan = "#9CA4B4",
		blue = "#9CA4B4",
		purple = "#A99BAA",
		brown = "#A58F83",
	},

	slate = {
		bg = "#171A1D",
		surface = "#22272B",
		line = "#30383D",
		muted = "#77838A",
		fg = "#CBD2D7",
		bright = "#E0E5E8",
		red = "#B69A9A",
		orange = "#B2A99A",
		yellow = "#B8C1C4",
		green = "#96A9A9",
		cyan = "#91A4B9",
		blue = "#91A4B9",
		purple = "#A5A1B5",
		brown = "#A99A8D",
	},

	paperless = {
		bg = "#191919",
		surface = "#242424",
		line = "#333333",
		muted = "#858178",
		fg = "#D5D2CA",
		bright = "#E8E5DC",
		red = "#B99B91",
		orange = "#B8A28F",
		yellow = "#C6BFB0",
		green = "#A9ADA1",
		cyan = "#A0A7A8",
		blue = "#A0A7A8",
		purple = "#B0A3AD",
		brown = "#A99580",
	},

	obsidian = {
		bg = "#141516",
		surface = "#1E2022",
		line = "#2B2E30",
		muted = "#70777A",
		fg = "#C9CCCD",
		bright = "#E0E3E3",
		red = "#B59A96",
		orange = "#A99F96",
		yellow = "#B5B9B8",
		green = "#98A7A3",
		cyan = "#9AA4B0",
		blue = "#9AA4B0",
		purple = "#A49BA8",
		brown = "#A18F7E",
	},

	cinder = {
		bg = "#1A1717",
		surface = "#272121",
		line = "#382D2C",
		muted = "#877875",
		fg = "#D1C8C5",
		bright = "#E5DBD7",
		red = "#C2AAA3",
		orange = "#B69A85",
		yellow = "#C2AAA3",
		green = "#A5A69B",
		cyan = "#9BA6A5",
		blue = "#9BA6A5",
		purple = "#AE969F",
		brown = "#AD927F",
	},

	ember = {
		bg = "#101111",
		surface = "#171918",
		line = "#292D2B",
		muted = "#92958C",
		fg = "#E9D8CB",
		bright = "#F2E5D9",
		red = "#C58C83",
		orange = "#D49A68",
		yellow = "#D5B77A",
		green = "#A9B18A",
		cyan = "#8EAAA3",
		blue = "#91A9B5",
		purple = "#B19AAE",
		brown = "#B49A82",
	},
}

local function make_theme(p)
	return {
		type = "dark",

		base_30 = {
			white = p.bright,
			black = p.bg,
			darker_black = p.bg,
			black2 = p.surface,
			one_bg = p.surface,
			one_bg2 = p.line,
			one_bg3 = p.line,
			grey = p.muted,
			grey_fg = p.muted,
			grey_fg2 = p.muted,
			light_grey = p.fg,
			red = p.red,
			baby_pink = p.red,
			pink = p.purple,
			line = p.line,
			green = p.green,
			vibrant_green = p.green,
			nord_blue = p.blue,
			blue = p.blue,
			yellow = p.yellow,
			sun = p.yellow,
			purple = p.purple,
			dark_purple = p.purple,
			teal = p.cyan,
			orange = p.orange,
			cyan = p.cyan,
			statusline_bg = p.surface,
			lightbg = p.surface,
			pmenu_bg = p.surface,
			folder_bg = p.blue,
		},

		base_16 = {
			base00 = p.bg,
			base01 = p.surface,
			base02 = p.line,
			base03 = p.muted,
			base04 = p.muted,
			base05 = p.fg,
			base06 = p.bright,
			base07 = p.bright,
			base08 = p.red,
			base09 = p.orange,
			base0A = p.yellow,
			base0B = p.green,
			base0C = p.cyan,
			base0D = p.blue,
			base0E = p.purple,
			base0F = p.brown,
		},
	}
end

function M.load(name)
	local base46 = require("base46")
	local palette = palettes[name]

	assert(palette, "Unknown theme: " .. name)

	base46.theme_tables[name] = make_theme(palette)
	base46.load(name)
	vim.g.colors_name = name
end

return M
