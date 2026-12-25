-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
--
vim.api.nvim_create_autocmd("ColorScheme", {
	callback = function()
		vim.api.nvim_set_hl(0, "Cursor", {
			fg = "#181616",
			bg = "#8A9A7B",
		})
	end,
})

local function update_dashboard_color()
	local file = io.open(vim.fn.expand("~/.cache/dms/dms-colors.json"), "r")
	if not file then
		return
	end

	local data = vim.json.decode(file:read("*a"))
	file:close()

	local mode = data.mode or "dark"
	local primary = data.colors[mode].primary

	vim.api.nvim_set_hl(0, "SnacksDashboardHeader", {
		fg = primary,
	})
end

update_dashboard_color()

vim.api.nvim_create_autocmd("Signal", {
	callback = update_dashboard_color,
})

vim.api.nvim_create_autocmd("User", {
	pattern = "VeryLazy",
	callback = function()
		vim.schedule(function()
			vim.cmd.colorscheme(require("config.theme"))
		end)
	end,
})
