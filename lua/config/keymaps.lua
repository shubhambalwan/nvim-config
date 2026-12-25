-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
--
vim.keymap.set("n", "<leader>ut", function()
	vim.ui.select({
		"dms",
		"moss",
		"dusk",
		"slate",
		"paperless",
		"obsidian",
		"cinder",
		"ember",
	}, { prompt = "Choose colorscheme" }, function(choice)
		if choice then
			vim.cmd.colorscheme(choice)
			vim.fn.writefile({ choice }, vim.fn.stdpath("config") .. "/theme.txt")
		end
	end)
end, { desc = "Choose theme" })
