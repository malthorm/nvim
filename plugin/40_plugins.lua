-- Make concise helpers for installing/adding plugins in two stages
local add = vim.pack.add
local now_if_args, later = Config.now_if_args, Config.later

-- Tree-sitter ================================================================
-- Add these plugins now if file (and not 'mini.starter') is shown after startup.
--
-- Troubleshooting:
-- - Run `:checkhealth vim.treesitter nvim-treesitter` to see potential issues.
-- - In case of errors related to queries for Neovim bundled parsers (like `lua`,
--   `vimdoc`, `markdown`, etc.), manually install them via 'nvim-treesitter'
--   with `:TSInstall <language>`.
now_if_args(function()
	-- Define hook to update tree-sitter parsers after plugin is updated
	local ts_update = function()
		vim.cmd("TSUpdate")
	end
	Config.on_packchanged("nvim-treesitter", { "update" }, ts_update, ":TSUpdate")

	add({
		"https://github.com/nvim-treesitter/nvim-treesitter",
		"https://github.com/nvim-treesitter/nvim-treesitter-textobjects",
	})

	-- To see available languages:
	-- - Execute `:=require('nvim-treesitter').get_available()`
	-- - Visit 'SUPPORTED_LANGUAGES.md' file at
	--   https://github.com/nvim-treesitter/nvim-treesitter/blob/main
	local languages = {
		-- These are already pre-installed with Neovim. Used as an example.
		"lua",
		"vimdoc",
		"markdown",
		"markdown_inline",
		"bash",
		"c",
		"cpp",
		"css",
		"csv",
		"dockerfile",
		"diff",
		"go",
		"html",
		"java",
		"javascript",
		"json",
		"make",
		"python",
		"ruby",
		"sql",
		"toml",
		"xml",
		"yaml",
	}
	local isnt_installed = function(lang)
		return #vim.api.nvim_get_runtime_file("parser/" .. lang .. ".*", false) == 0
	end
	local to_install = vim.tbl_filter(isnt_installed, languages)
	if #to_install > 0 then
		require("nvim-treesitter").install(to_install)
	end

	-- Enable tree-sitter after opening a file for a target language
	local filetypes = {}
	for _, lang in ipairs(languages) do
		for _, ft in ipairs(vim.treesitter.language.get_filetypes(lang)) do
			table.insert(filetypes, ft)
		end
	end
	local ts_start = function(ev)
		vim.treesitter.start(ev.buf)
	end
	Config.new_autocmd("FileType", filetypes, ts_start, "Start tree-sitter")
end)

-- Language servers ===========================================================
-- Here Neovim itself is a client (see `:h vim.lsp`).
-- Neovim's team collects commonly used configurations for most language servers
-- inside 'neovim/nvim-lspconfig' plugin.
now_if_args(function()
	if vim.fn.has("nvim-0.11") == 0 then
		return
	end

	add({ "https://github.com/neovim/nvim-lspconfig" })

	-- Use `:h vim.lsp.enable()` to automatically enable language server based on
	-- the rules provided by 'nvim-lspconfig'.
	-- Use `:h vim.lsp.config()` or 'after/lsp/' directory to configure servers.

	vim.lsp.enable({
		"basedpyright",
		-- "lua_ls",
		-- "gopls",
		"ruff",
		-- "tinymist",
		-- "obsidian-ls",
		-- "zls",
	})

	-- Zig stuff
	-- now_if_args(function()
	-- 	add({ 'https://codeberg.org/ziglang/zig.vim', })
end)

-- Java stuff
-- 	now_if_args(function()
-- 		add({ "https://github.com/mfussenegger/nvim-jdtls" })
-- 	end)
--
-- 	local function java_skeleton()
-- 		local path = vim.api.nvim_buf_get_name(0)
-- 		local class_name = vim.fn.fnamemodify(path, ":t:r")
--
-- 		local pkg = nil
-- 		for _, marker in ipairs({ "src/main/java/", "src/test/java/" }) do
-- 			local idx = path:find(marker, 1, true)
-- 			if idx then
-- 				local rel = path:sub(idx + #marker)
-- 				rel = vim.fn.fnamemodify(rel, ":h")
-- 				pkg = rel:gsub("/", ".")
-- 				break
-- 			end
-- 		end
--
-- 		local lines = {}
-- 		if pkg and pkg ~= "." then
-- 			table.insert(lines, "package " .. pkg .. ";")
-- 			table.insert(lines, "")
-- 		end
-- 		table.insert(lines, "public class " .. class_name .. " {")
-- 		table.insert(lines, "    ")
-- 		table.insert(lines, "}")
--
-- 		vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
-- 		vim.api.nvim_win_set_cursor(0, { #lines - 1, 4 })
-- 	end
--
-- 	vim.api.nvim_create_user_command("JavaSkeleton", java_skeleton, { desc = "Insert Java class skeleton" })
--
-- 	-- Obsidian native completion
-- 	local chars = {}
-- 	for i = 32, 126 do
-- 		table.insert(chars, string.char(i))
-- 	end
-- 	vim.api.nvim_create_autocmd("LspAttach", {
-- 		callback = function(ev)
-- 			local buf = ev.buf
-- 			local client = vim.lsp.get_client_by_id(ev.data.client_id)
-- 			if client and client.name == "obsidian-ls" then
-- 				-- HACK: trigger on every ASCII char until neovim respects isIncomplete properly
-- 				client.server_capabilities.completionProvider.triggerCharacters = chars
-- 				vim.bo[buf].completeopt = "menuone,noselect,fuzzy,nosort"
-- 				vim.lsp.completion.enable(true, client.id, buf, { autotrigger = true })
-- 			end
-- 		end,
-- 	})
-- end)

-- Formatting =================================================================
-- Neovim has built-in tools for text formatting (see `:h gq` and `:h 'formatprg'`).
-- They can be used to configure external programs, but it might become tedious.
later(function()
	add({ "https://github.com/stevearc/conform.nvim" })

	-- See also:
	-- - `:h Conform`
	-- - `:h conform-options`
	-- - `:h conform-formatters`
	require("conform").setup({
		default_format_opts = {
			-- Allow formatting from LSP server if no dedicated formatter is available
			lsp_format = "fallback",
		},
		-- Map of filetype to formatters
		formatters_by_ft = {
			-- go = { "gofumpt" },
			-- gomod = { "gofumpt" },
			-- gowork = { "gofumpt" },
			-- javascript = { "prettier" },
			-- json = { "prettier" },
			-- lua = { "stylua" },
			python = {
				python = function(bufnr)
					if require("conform").get_formatter_info("ruff_format", bufnr).available then
						return { "ruff_format" }
					else
						return { "black" }
					end
				end,
			},
		},
	})
end)

-- Snippets ===================================================================

-- Although 'mini.snippets' provides functionality to manage snippet files, it
-- deliberately doesn't come with those.
--
-- The 'rafamadriz/friendly-snippets' is currently the largest collection of
-- snippet files. They are organized in 'snippets/' directory (mostly) per language.
-- 'mini.snippets' is designed to work with it as seamlessly as possible.
-- See `:h MiniSnippets.gen_loader.from_lang()`.
later(function()
	add({ "https://github.com/rafamadriz/friendly-snippets" })
end)


-- Colorscheme ================================================================
Config.now(function()
	add({ "https://github.com/webhooked/kanso.nvim" })

	require("kanso").setup({
		-- Use mist for both, so a light terminal background can't switch the variant
		background = { dark = "mist", light = "mist" },
	})

	vim.cmd("colorscheme kanso-mist")
end)

-- Better built-in terminal ===================================================
later(function()
	add({ "https://github.com/kassio/neoterm" })

	-- Enable bracketed paste
	vim.g.neoterm_bracketed_paste = 1
	-- Dont add extra call to REPL when sending
	vim.g.neoterm_dicret_open_repl = 1
	-- Open terminal to the right by default
	vim.g.neoterm_default_mod = "vertical"
	-- Scroll to recent command when it is executed
	vim.g.neoterm_autoscroll = 1
	-- Don't automap keys
	pcall(vim.keymap.del, "n", ",tt")
	-- Change default shell to zsh (it it is installed)
	vim.g.neoterm_shell = vim.fn.executable("nu") == 1 and "nu" or (vim.fn.executable("zsh") == 1 and "zsh" or "bash")
end)

-- SQL stuff ==================================================================
later(function()
	add({
		"https://github.com/MunifTanjim/nui.nvim",
		"https://github.com/kndndrj/nvim-dbee",
	})

	require("dbee").setup()
end)

-- Test runner ================================================================
later(function()
	add({
		"https://github.com/tpope/vim-dispatch",
		"https://github.com/vim-test/vim-test",
	})
	vim.cmd([[let test#strategy = 'neoterm']])
	vim.cmd([[let test#python#runner = 'pytest']])
	-- vim.cmd([[let test#java#runner = 'maventest']])
end)

later(function()
	add({ "https://github.com/MeanderingProgrammer/render-markdown.nvim" })
	require("render-markdown").setup({})
end)
