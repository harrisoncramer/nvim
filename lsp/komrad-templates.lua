--- @class vim.lsp.Config
local kinds = {
	"^(.*)/bundles/.+%.yaml$",
	"^(.*)/profiles/.+/profile%.yaml$",
	"^(.*)/workflows/.+%.yaml$",
	"^(.*)/execution%-profiles/.+/execution%-profile%.yaml$",
}

return {
	cmd = { "komrad", "templates", "lsp" },
	filetypes = { "yaml" },
	root_dir = function(bufnr, on_dir)
		local path = vim.api.nvim_buf_get_name(bufnr)
		for _, pattern in ipairs(kinds) do
			local root = path:match(pattern)
			if root then
				return on_dir(root)
			end
		end
	end,
}
