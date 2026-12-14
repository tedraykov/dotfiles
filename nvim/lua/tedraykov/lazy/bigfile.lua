return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	opts = {
		-- only the bigfile module is enabled; other snacks modules stay off
		bigfile = {
			enabled = true,
			size = 2 * 1024 * 1024, -- 2 MiB, same threshold as before
		},
	},
}
