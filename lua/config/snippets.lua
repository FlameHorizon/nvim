-- Minimal snippet engine on top of the native vim.snippet.
-- Syntax: $1, ${1:default} (repeating $1 mirrors the placeholder), $0 = final cursor.
-- Add snippets as: snippets.<filetype>.<trigger> = "body"

local M = {}

M.snippets = {
	c = {
		ts = table.concat({
			"typedef struct ${1:name} $1;",
			"struct $1",
			"{",
			"\t$0",
			"};",
		}, "\n"),
	},
}
-- C++ shares the C snippets
M.snippets.cpp = M.snippets.c

-- Expand the trigger word before the cursor. Returns true if a snippet was expanded.
function M.expand()
	local col = vim.api.nvim_win_get_cursor(0)[2]
	local before = vim.api.nvim_get_current_line():sub(1, col)
	local trigger = before:match("[%w_]+$")
	local body = trigger and (M.snippets[vim.bo.filetype] or {})[trigger]
	if not body then
		return false
	end
	local row = vim.api.nvim_win_get_cursor(0)[1] - 1
	vim.api.nvim_buf_set_text(0, row, col - #trigger, row, col, {})
	vim.snippet.expand(body)
	return true
end

return M
