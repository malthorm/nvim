local jdtls = require("jdtls")
local root = require("jdtls.setup").find_root({ ".git", "mvnw", "gradlew", "pom.xml" })
local workspace = vim.fn.stdpath("data") .. "/jdtls-workspace/" .. vim.fn.fnamemodify(root, ":p:h:t")

jdtls.start_or_attach({
	cmd = { "jdtls", "-data", workspace },
	root_dir = root,
})

-- Buffer-local jdtls keymaps
vim.keymap.set("n", "<Leader>lo", jdtls.organize_imports, { buffer = true, desc = "Organize imports" })
vim.keymap.set("n", "<Leader>lv", jdtls.extract_variable, { buffer = true, desc = "Extract variable" })
vim.keymap.set("n", "<Leader>lm", jdtls.extract_method, { buffer = true, desc = "Extract method" })

vim.keymap.set("n", "<Leader>lk", "<Cmd>JavaSkeleton<CR>", { buffer = true, desc = "Insert class skeleton" })

-- Organize imports on save
vim.api.nvim_create_autocmd("BufWritePre", {
	buffer = 0,
	callback = function()
		jdtls.organize_imports()
	end,
	desc = "Organize Java imports on save",
})

-- makeprg / errorformat for :make + quickfix
if root and vim.fn.filereadable(root .. "/pom.xml") == 1 then
	vim.bo.makeprg = "mvn -q compile"
	vim.bo.errorformat = "%f:[%l\\,%c] %m"
elseif root and vim.fn.filereadable(root .. "/gradlew") == 1 then
	vim.bo.makeprg = "./gradlew compileJava -q"
	vim.bo.errorformat = "%f:%l: %m" -- adjust once you see real Gradle output
else
	vim.bo.makeprg = "javac %"
	vim.bo.errorformat = "%f:%l: %t%*[a-z]: %m"
end
