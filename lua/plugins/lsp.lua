return {
	"neovim/nvim-lspconfig",

	dependencies = {
		{ "mason-org/mason.nvim", opts = {} },
		"mason-org/mason-lspconfig.nvim",
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		{ "j-hui/fidget.nvim", opts = {} },

		-- Blink completion
		{
			"saghen/blink.cmp",
			version = "1.*",
			build = "",
			opts = {
				fuzzy = { implementation = "lua" },

				keymap = {
					preset = "default",
					["<CR>"] = { "accept", "fallback" }, -- ENTER to accept
				},

				-- FIX 1: remove luasnip from sources
				sources = {
					default = { "lsp", "path", "buffer" },
				},

				-- FIX 2: use snippets preset = "luasnip"
				snippets = {
					preset = "luasnip",
				},
			},
		},

		-- Snippets
		{ "L3MON4D3/LuaSnip", version = "v2.*", build = "make install_jsregexp" },
		"rafamadriz/friendly-snippets",

		-- Formatting + linting
		"nvimtools/none-ls.nvim",
		"jay-babu/mason-null-ls.nvim",

		-- Debugging
		"mfussenegger/nvim-dap",
		{ "rcarriga/nvim-dap-ui", dependencies = { "nvim-neotest/nvim-nio" } },
		"jay-babu/mason-nvim-dap.nvim",

		-- Code actions menu
		"weilbith/nvim-code-action-menu",
	},

	config = function()
		-------------------------------------
		-- LSP ATTACH
		-------------------------------------
		vim.api.nvim_create_autocmd("LspAttach", {
			group = vim.api.nvim_create_augroup("kickstart-lsp-attach", { clear = true }),
			callback = function(event)
				local map = function(keys, func, desc, mode)
					mode = mode or "n"
					vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
				end

				map("grn", vim.lsp.buf.rename, "Rename symbol")
				map("gra", vim.lsp.buf.code_action, "Code Action", { "n", "x" })
				map("grm", ":CodeActionMenu<CR>", "Code Action Menu")

				map("grr", require("telescope.builtin").lsp_references, "References")
				map("gri", require("telescope.builtin").lsp_implementations, "Implementation")
				map("grd", require("telescope.builtin").lsp_definitions, "Definition")
				map("grD", vim.lsp.buf.declaration, "Declaration")
				map("grt", require("telescope.builtin").lsp_type_definitions, "Type Definition")

				map("<leader>oi", function()
					vim.lsp.buf.execute_command({
						command = "_typescript.organizeImports",
						arguments = { vim.api.nvim_buf_get_name(0) },
					})
				end, "Organize Imports")
			end,
		})

		-------------------------------------
		-- AUTOFORMAT
		-------------------------------------
		vim.api.nvim_create_autocmd("BufWritePre", {
			callback = function()
				vim.lsp.buf.format({ async = false })
			end,
		})

		-------------------------------------
		-- DIAGNOSTICS
		-------------------------------------
		vim.diagnostic.config({
			severity_sort = true,
			float = { border = "rounded", source = "if_many" },
			virtual_text = { spacing = 2, source = "if_many" },
		})

		-------------------------------------
		-- SNIPPETS (LuaSnip)
		-------------------------------------
		require("luasnip.loaders.from_vscode").lazy_load()

		-------------------------------------
		-- LSP SERVERS
		-------------------------------------
		local capabilities = require("blink.cmp").get_lsp_capabilities()

		local servers = {
			lua_ls = {
				settings = { Lua = { completion = { callSnippet = "Replace" } } },
			},
			ts_ls = {},
			tailwindcss = {},
			clangd = {},
			html = {},
			cssls = {},
			pyright = {},
			jdtls = {},
		rust_analyzer = {},
			gopls = {
				settings = {
					gopls = {
						gofumpt = true,
						codelenses = {
							gc_details = false,
							generate = true,
							regenerate_cgo = true,
							run_govulncheck = true,
							test = true,
							tidy = true,
							upgrade_dependency = true,
							vendor = true,
						},
						hints = {
							assignVariableTypes = true,
							compositeLiteralFields = true,
							compositeLiteralTypes = true,
							constantValues = true,
							functionTypeParameters = true,
							parameterNames = true,
							rangeVariableTypes = true,
						},
						analyses = {
							nilness = true,
							unusedparams = true,
							unusedwrite = true,
							useany = true,
						},
						usePlaceholders = true,
						completeUnimported = true,
						deepCompletion = true,
					},
				},
			},
		}

		local ensure = vim.tbl_keys(servers)
		vim.list_extend(ensure, {
			"stylua",
			"clangd",
			"pyright",
			"rust-analyzer",
			"jdtls",
			"typescript-language-server",
			"tailwindcss-language-server",
			"html-lsp",
			"css-lsp",
		})

		require("mason-tool-installer").setup({ ensure_installed = ensure })

		require("mason-lspconfig").setup({
			handlers = {
				function(server_name)
					local server = servers[server_name] or {}
					server.capabilities = vim.tbl_deep_extend("force", {}, capabilities, server.capabilities or {})
					require("lspconfig")[server_name].setup(server)
				end,
			},
		})

		-------------------------------------
		-- NONE-LS (formatting + linting)
		-------------------------------------
		local null_ls = require("null-ls")
		null_ls.setup({
			sources = {
				null_ls.builtins.formatting.prettier,
				null_ls.builtins.diagnostics.eslint_d,
				null_ls.builtins.code_actions.eslint_d,
				null_ls.builtins.formatting.black,
				null_ls.builtins.diagnostics.flake8,
				null_ls.builtins.formatting.clang_format,
				null_ls.builtins.diagnostics.clang_check,
				null_ls.builtins.formatting.rustfmt,
				null_ls.builtins.formatting.goimports,
				null_ls.builtins.diagnostics.golangci_lint,
			},
		})

		require("mason-null-ls").setup({
			ensure_installed = {
				"prettier",
				"eslint_d",
				"black",
				"flake8",
				"clang-format",
				"goimports",
				"golangci-lint",
			},
		})

		-------------------------------------
		-- DAP + UI
		-------------------------------------
		require("mason-nvim-dap").setup({
			ensure_installed = { "python", "js-debug-adapter", "codelldb", "java-debug-adapter", "delve" },
			automatic_installation = true,
		})

		local dap = require("dap")
		local dapui = require("dapui")
		dapui.setup()

		vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint)
		vim.keymap.set("n", "<leader>dc", dap.continue)
		vim.keymap.set("n", "<leader>do", dap.step_over)
		vim.keymap.set("n", "<leader>di", dap.step_into)
		vim.keymap.set("n", "<leader>du", dapui.toggle)

		dap.listeners.after.event_initialized["dapui_config"] = function()
			dapui.open()
		end
		dap.listeners.before.event_terminated["dapui_config"] = function()
			dapui.close()
		end
		dap.listeners.before.event_exited["dapui_config"] = function()
			dapui.close()
		end
	end,
}
