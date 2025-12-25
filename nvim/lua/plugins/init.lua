return {
	-- =====================================================
	-- Colorscheme
	-- =====================================================
	"Mofiqul/vscode.nvim",

	-- =====================================================
	-- LSP
	-- =====================================================
	"neovim/nvim-lspconfig",

	-- =====================================================
	-- Autocompletion (FIXED: LuaSnip, NOT vsnip)
	-- =====================================================
	{
		"hrsh7th/nvim-cmp",
		dependencies = {
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-buffer",
			"hrsh7th/cmp-path",
			"hrsh7th/cmp-cmdline",

			-- 🔴 REMOVE vsnip, ADD LuaSnip
			"L3MON4D3/LuaSnip",
			"saadparwaiz1/cmp_luasnip",
			"rafamadriz/friendly-snippets",
		},
	},

	-- =====================================================
	-- Auto pairs
	-- =====================================================
	{
		"echasnovski/mini.pairs",
		version = false,
		config = function()
			require("mini.pairs").setup()
		end,
	},

	-- =====================================================
	-- Treesitter
	-- =====================================================
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "master",
		lazy = false,
		build = ":TSUpdate",
	},

	-- =====================================================
	-- Fuzzy Finder (fzf)
	-- =====================================================
	{
		"junegunn/fzf",
		build = function()
			vim.fn["fzf#install"]()
		end,
	},

	{
		"junegunn/fzf.vim",
		dependencies = {
			"junegunn/fzf",
		},
	},

	-- =====================================================
	-- LaTeX
	-- =====================================================
	{
		"lervag/vimtex",
		lazy = false,
		init = function()
			vim.g.vimtex_view_method = "zathura"
			vim.g.vimtex_compiler_latexmk = {
				executable = "latexmk",
				options = {
					"-xelatex",
					"-verbose",
					"-file-line-error",
					"-synctex=1",
					"-shell-escape",
				},
			}
		end,
	},
}
