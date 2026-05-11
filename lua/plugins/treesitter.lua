return {
	'nvim-treesitter/nvim-treesitter',
	build = ":TSUpdate",
	config = function()
		local status, configs = pcall(require, "nvim-treesitter.configs")
		if not status then return end

		configs.setup({
			highlight = { enable = true },
			indent = { enable = true },
			autotage = { enable = true },
			ensure_installed = {
				"lua", "vim", "vimdoc", "query", "markdown", "typescript", "go", "rust", "toml",
			},
			auto_install = false,
		})
	end
}
