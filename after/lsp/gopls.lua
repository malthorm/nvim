return {
	settings = {
		gopls = {
			gofumpt = true,
			-- staticcheck = true,
			usePlaceholders = true,
			completeUnimported = true,
			symbolScope = "workspace",
			symbolStyle = "Dynamic",

			codelenses = {
				generate = true,
				tidy = true,
				upgrade_dependency = true,
				vendor = true,
				run_govulncheck = true,
			},

			analyses = {
				unusedparams = true,
				unreachable = true,
				nilness = true,
				shadow = true,
				unusedvariable = true, -- catches variables declared but never used beyond the compiler's check
				useany = true, -- flags `interface{}` where `any` should be used
				ST1000 = false,
			},

			hints = {
				assignVariableTypes = true, -- show inferred type on := assignments
				parameterNames = true, -- show param names at call sites
				constantValues = true, -- show values of named constants
				compositeLiteralTypes = true, -- show type on composite literals
			},
		},
	},

	on_attach = function(client, buf_id)
		-- Keep Mini completion snappy; same idea as MiniMax's lua_ls example
		if client.server_capabilities.completionProvider then
			client.server_capabilities.completionProvider.triggerCharacters = { ".", '"' }
		end

		-- Optional: format on save through conform
		-- vim.api.nvim_create_autocmd("BufWritePre", {
		--   buffer = buf_id,
		--   callback = function()
		--     require("conform").format({ bufnr = buf_id, timeout_ms = 1000 })
		--   end,
		-- })
	end,
}
