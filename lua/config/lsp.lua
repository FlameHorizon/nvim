-- Native LSP (Neovim 0.11+). No plugins: servers must be installed and on PATH.
-- Add a server: put its config in `servers`, install the executable, restart nvim.

local servers = {
	clangd = {
		cmd = { "clangd" },
		filetypes = { "c", "cpp" },
		root_markers = { "compile_commands.json", "compile_flags.txt", ".clangd", ".git" },
	},
	lua_ls = {
		cmd = { "lua-language-server" },
		filetypes = { "lua" },
		root_markers = { ".luarc.json", ".git" },
		settings = { Lua = { diagnostics = { globals = { "vim" } } } },
	},
}

for name, config in pairs(servers) do
	-- Only enable servers whose executable exists, to avoid spawn errors
	if vim.fn.executable(config.cmd[1]) == 1 then
		vim.lsp.config(name, config)
		vim.lsp.enable(name)
	end
end

-- Keymaps, set only in buffers with an attached LSP client
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("user-lsp-keymaps", { clear = true }),
	callback = function(args)
		local function map(lhs, rhs, desc)
			vim.keymap.set("n", lhs, rhs, { buffer = args.buf, desc = desc })
		end
		map("gd", vim.lsp.buf.definition, "Go to definition")
		map("gD", vim.lsp.buf.declaration, "Go to declaration")
		map("gr", vim.lsp.buf.references, "References")
		map("<leader>rn", vim.lsp.buf.rename, "Rename")
		map("<leader>d", vim.diagnostic.open_float, "Line diagnostics")
		-- Defaults in 0.11+: K hover, grn rename, gra code action, grr references, <C-]> definition
	end,
})
