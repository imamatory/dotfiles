-- Options that deviate from LazyVim defaults (or reproduce old prefs)
local opt = vim.opt

vim.g.autoformat = false

-- Project root = git root of the cwd, whatever file is open. LazyVim's root specs
-- follow the current buffer, so search narrows (or jumps away) on files from LSP
-- sub-packages, nested repos or dependencies.
vim.g.root_spec = {
	function()
		return vim.fs.root(vim.uv.cwd(), ".git")
	end,
	"cwd",
}

opt.wrap = false
opt.swapfile = false
opt.inccommand = "nosplit"
opt.spell = false
opt.conceallevel = 0
opt.relativenumber = false
-- Registers stay internal; <leader>y/<leader>p/<leader>P are the only bridge to the system clipboard
opt.clipboard = ""
opt.undodir = vim.fn.stdpath("state") .. "/undo"
opt.undofile = true
