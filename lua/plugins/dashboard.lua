local header_file = vim.fn.stdpath("config") .. "/ascii/header.txt"

local function read_header()
	local file = io.open(header_file, "r")
	if not file then
		return ""
	end

	local content = file:read("*a")
	file:close()
	return content
end

return {
	{
		"folke/snacks.nvim",
		opts = {
			dashboard = {
				preset = {
					header = read_header(),
					keys = {
						{ key = "n", desc = "New File", action = ":ene | startinsert" },
						{ key = "q", desc = "Quit", action = ":qa" },
					},
				},
				sections = {
					{
						section = "header",
						padding = 1,
						indent = 0,
					},
					{ section = "keys", gap = 1, padding = 1 },
				},
			},
		},
	},
}
