return {
	-- "mrjones2014/smart-splits.nvim",
	"smart-splits-nvim/smart-splits.nvim",
	version = "^3.0.0",
	dependencies = {
		{
			-- NOTE: created when the v3 move began but user hasn't commited since? https://github.com/smart-splits-nvim/backend-wezterm
			"smart-splits-nvim/backend-wezterm",
			main = "smart-splits-backend-wezterm",
			opts = {
				--[[ backend-specific options go here ]]
			},
		},
	},
	opts = {
		mux = { backend = "smart-splits-backend-wezterm" },
		-- name/path of the wezterm binary; used only by :checkhealth's diagnostic version probe,
		-- never on any hot path (see "How it works")
		cli_path = "wezterm",
	},
	config = function()
		require("smart-splits").setup()
		-- recommended mappings
		-- resizing splits
		-- these keymaps will also accept a range,
		-- for example `10<A-h>` will `resize_left` by `(10 * config.default_amount)`
		vim.keymap.set("n", "<A-h>", require("smart-splits").resize_left)
		vim.keymap.set("n", "<A-j>", require("smart-splits").resize_down)
		vim.keymap.set("n", "<A-k>", require("smart-splits").resize_up)
		vim.keymap.set("n", "<A-l>", require("smart-splits").resize_right)
		-- moving between splits
		vim.keymap.set("n", "<C-h>", require("smart-splits").move_cursor_left)
		vim.keymap.set("n", "<C-j>", require("smart-splits").move_cursor_down)
		vim.keymap.set("n", "<C-k>", require("smart-splits").move_cursor_up)
		vim.keymap.set("n", "<C-l>", require("smart-splits").move_cursor_right)
		-- TODO: check but this no longer exists in v3 and probably ust works?
		-- vim.keymap.set("n", "<C-w>w", require("smart-splits").move_cursor_previous)
		-- swapping buffers between windows
		-- TODO: maybe swap this to something else
		vim.keymap.set("n", "<leader><leader>h", require("smart-splits").swap_buf_left)
		vim.keymap.set("n", "<leader><leader>j", require("smart-splits").swap_buf_down)
		vim.keymap.set("n", "<leader><leader>k", require("smart-splits").swap_buf_up)
		vim.keymap.set("n", "<leader><leader>l", require("smart-splits").swap_buf_right)
	end,
}
