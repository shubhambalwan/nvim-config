-- Cursor follows the active theme
local function update_cursor_color()
	local normal = vim.api.nvim_get_hl(0, { name = "Normal", link = false })
	local accent = vim.api.nvim_get_hl(0, { name = "String", link = false })

	vim.api.nvim_set_hl(0, "Cursor", { fg = normal.bg, bg = accent.fg })
end

vim.opt.guicursor:append("a:Cursor/lCursor")
update_cursor_color()

vim.api.nvim_create_autocmd("ColorScheme", {
	callback = update_cursor_color,
})

-- Dashboard header uses the DMS color only with the dms theme
local function update_dashboard_color()
	if vim.g.colors_name ~= "dms" then
		return
	end

	local path = vim.fn.expand("~/.cache/dms/dms-colors.json")
	local file = io.open(path, "r")

	if not file then
		return
	end

	local content = file:read("*a")
	file:close()

	local ok, data = pcall(vim.json.decode, content)
	if not ok or not data or not data.colors then
		return
	end

	local mode = data.mode or "dark"
	local colors = data.colors[mode]

	if not colors or not colors.primary then
		return
	end

	vim.api.nvim_set_hl(0, "SnacksDashboardHeader", {
		fg = colors.primary,
	})
end

update_dashboard_color()

vim.api.nvim_create_autocmd({ "ColorScheme", "Signal" }, {
	callback = update_dashboard_color,
})
