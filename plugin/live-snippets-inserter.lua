-- load plugin
local ok, cps = pcall(require, "live-snippets-inserter")
if not ok then
	return
end

-- create command
vim.api.nvim_create_user_command("InsertSnippet", function()
	cps.insert_snippet()
end, {})
