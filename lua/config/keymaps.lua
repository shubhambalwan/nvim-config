local themes = {
	"dms",
	"moss",
	"dusk",
	"slate",
	"paperless",
	"obsidian",
	"cinder",
	"ember",
}

vim.keymap.set("n", "<leader>ut", function()
	local width = 30
	local height = #themes
	local buf = vim.api.nvim_create_buf(false, true)

	vim.api.nvim_buf_set_lines(buf, 0, -1, false, themes)

	local win = vim.api.nvim_open_win(buf, true, {
		relative = "editor",
		width = width,
		height = height,
		row = math.floor((vim.o.lines - height) / 2) - 1,
		col = math.floor((vim.o.columns - width) / 2),
		style = "minimal",
		border = "single",
		title = " Themes ",
		title_pos = "center",
	})

	vim.wo[win].cursorline = true
	vim.wo[win].winhighlight = "Normal:Normal,FloatBorder:FloatBorder"

	local function close()
		if vim.api.nvim_win_is_valid(win) then
			vim.api.nvim_win_close(win, true)
		end
	end

	local function select_theme()
		local index = vim.api.nvim_win_get_cursor(win)[1]
		local choice = themes[index]

		close()

		vim.cmd.colorscheme(choice)
		vim.fn.writefile({ choice }, vim.fn.stdpath("config") .. "/theme.txt")
	end

	vim.keymap.set("n", "<CR>", select_theme, {
		buffer = buf,
		silent = true,
	})

	vim.keymap.set("n", "q", close, {
		buffer = buf,
		silent = true,
	})

	vim.keymap.set("n", "<Esc>", close, {
		buffer = buf,
		silent = true,
	})
end, { desc = "Choose theme" })
