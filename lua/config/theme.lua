local theme_file = vim.fn.stdpath("config") .. "/theme.txt"

local file = io.open(theme_file, "r")
if not file then
	return "ember"
end

local theme = file:read("*l")
file:close()

return theme ~= "" and theme or "ember"
