return {
	'mrcjkb/rustaceanvim',
	version = '^5',
	lazy = false,
	config = function()
		vim.g.rustaceanvim = {
			server = {
				on_attach = function(client, bufnr)
					-- lsp.lua에 LspAttach 자동 명령이 실행되므로 키맵 다시 설정할 필요 x
				end,
				default_settings = {
					['rust-analyzer'] = {
						cargo = { allFeatures = true },
						checkOnSave = true,
						check = { command = "clippy" },
					},
				},
			},
		}
	end
}
