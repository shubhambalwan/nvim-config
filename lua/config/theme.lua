local themes = {
	dms = true,
	moss = true,
	dusk = true,
	slate = true,
	paperless = true,
	obsidian = true,
	cinder = true,
	ember = true,
}

local path = vim.fn.stdpath("config") .. "/theme.txt"
local lines = vim.fn.readfile(path)
local theme = vim.trim(lines[1] or "")

if themes[theme] then
	return theme
end

return "ember"
