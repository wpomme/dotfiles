-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

-- Setup lazy.nvim
require("lazy").setup({
	spec = {
		-- import your plugins
		{ import = "plugins" },
	},
	-- Configure any other settings here. See the documentation for more details.
	-- colorscheme that will be used when installing plugins.
	install = { colorscheme = { "habamax" } },
	-- automatically check for plugin updates
	checker = { enabled = true },
})

-- telescope.nvim
local builtin = require("telescope.builtin")

-- formatter
vim.api.nvim_create_autocmd("BufWritePre", {
	pattern = "*",
	callback = function(args)
		require("conform").format({ bufnr = args.buf })
	end,
})

-- プラグインによるキーマップはここで設定する
-- setup keymaps (applies to every LSP-attached buffer)
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("lsp-keymaps", { clear = true }),
	callback = function(event)
		local map = function(mode, lhs, rhs, desc)
			vim.keymap.set(mode, lhs, rhs, { buffer = event.buf, desc = desc })
		end
		map("n", "gd", vim.lsp.buf.definition, "Goto Definition")
		map("n", "gr", vim.lsp.buf.references, "References")
		map("n", "gI", vim.lsp.buf.implementation, "Goto Implementation")
		map("n", "gy", vim.lsp.buf.type_definition, "Goto T[y]pe Definition")
		map("n", "gD", vim.lsp.buf.declaration, "Goto Declaration")
		map("n", "K", vim.lsp.buf.hover, "Hover")
		map("n", "gK", vim.lsp.buf.signature_help, "Signature Help")
		map("i", "<c-k>", vim.lsp.buf.signature_help, "Signature Help")
		map({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, "Code Action")
		map("n", "<leader>cc", vim.lsp.codelens.run, "Run Codelens")
		map("n", "<leader>cC", function()
			vim.lsp.codelens.enable(true, { bufnr = 0 })
		end, "Refresh & Display Codelens")
		map("n", "<leader>cr", vim.lsp.buf.rename, "Rename")
		-- find
		map("n", "<leader>ff", builtin.find_files, "Telescope find files")
		map("n", "<leader>fg", builtin.live_grep, "Telescope live grep")
		map("n", "<leader>fb", builtin.buffers, "Telescope buffers")
		map("n", "<leader>fh", builtin.help_tags, "Telescope help tags")
		-- git
		map("n", "<leader>gs", "<cmd>Telescope git_status<CR>", "git status")
		-- search
		map("n", "<leader>sa", "<cmd>Telescope autocommands<cr>", "Auto Commands")
		map("n", "<leader>sc", builtin.commands, "Commands")
		map("n", "<leader>sch", builtin.command_history, "Command History")
		map("n", "<leader>sk", builtin.keymaps, "Key Maps")
	end,
})

-- Uses blink.cmp V2
build = function()
	require("blink.cmp").build():pwait()
end
