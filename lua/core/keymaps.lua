-- Set Leader Key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

--Disable spacebar key's default behaviour in Normal and Visual modes
vim.keymap.set({ "n", "v" }, "<Space>", "<Nop>", { silent = true })

--For consciseness
local opts = { noremap = true, silent = true }

--saveFile
vim.keymap.set("n", "<C-s>", "<cmd> w <CR>", opts)

--saveFile with no AutoFormatting
vim.keymap.set("n", "<leader>sn", "<cmd>noautocmd w <CR>", opts)

--quitFile
vim.keymap.set("n", "<C-q>", "<cmd> q <CR>", opts)

--deleteCharacter without copying into register
vim.keymap.set("n", "x", '"_x', opts)

--verticalScroll and Center
vim.keymap.set("n", "<C-d>", "<C-d>zz", opts)
vim.keymap.set("n", "<C-u>", "<C-u>zz", opts)

--FindAndCenter
vim.keymap.set("n", "n", "nzzzv", opts)
vim.keymap.set("n", "N", "Nzzzv", opts)

--ResizeSplits
vim.keymap.set("n", "<Up>", ":resize -2<CR>", opts)
vim.keymap.set("n", "<Down>", ":resize +2<CR>", opts)
vim.keymap.set("n", "<Left>", ":vertical resize -2<CR>", opts)
vim.keymap.set("n", "<Right>", ":vertical resize +2<CR>", opts)

--BufferNav
vim.keymap.set("n", "<Tab>", ":bnext<CR>", opts)
vim.keymap.set("n", "<S-Tab>", ":bprevious<CR>", opts)
vim.keymap.set("n", "<leader>x", ":Bdelete!<CR>", opts)
vim.keymap.set("n", "<leader>b", "<cmd> enew <CR>", opts)

--WindowManagement
vim.keymap.set("n", "<leader>v", "<C-w>v", opts)
vim.keymap.set("n", "<leader>h", "<C-w>s", opts)
vim.keymap.set("n", "<leader>se", "<C-w>=", opts)
vim.keymap.set("n", "<leader>wx", ":close<CR>", opts)

--SplitNav
vim.keymap.set("n", "<C-k>", ":wincmd k<CR>", opts)
vim.keymap.set("n", "<C-j>", ":wincmd j<CR>", opts)
vim.keymap.set("n", "<C-h>", ":wincmd h<CR>", opts)
vim.keymap.set("n", "<C-l>", ":wincmd l<CR>", opts)

--Tabs
vim.keymap.set("n", "<leader>to", ":tabnew<CR>", opts)
vim.keymap.set("n", "<leader>tx", ":tabclose<CR>", opts)
vim.keymap.set("n", "<leader>tn", ":tabn<CR>", opts)
vim.keymap.set("n", "<leader>tp", ":tabp<CR>", opts)

--ToggleLineWrap
vim.keymap.set("n", "<leader>lw", "<cmd>set wrap!<CR>", opts)

--StayInIndent
vim.keymap.set("v", "<", "<gv", opts)
vim.keymap.set("v", ">", ">gv", opts)

--KeepLastYankedAfterPasting
vim.keymap.set("v", "p", '"_dP', opts)

--Diagnostic KeyMaps
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Go to previous diagnostic message" })
vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Go to next diagnostic message" })
vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { desc = "Open floating diagnostic message" })
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostics list" })

vim.keymap.set("n", "<leader>i", function()
	local pattern = vim.fn.input("/")
	if pattern ~= "" then
		-- Execute the search
		local status, _ = pcall(vim.cmd, "normal! /" .. pattern .. "\n")
		-- Only go to insert mode if the search actually found something
		if status then
			vim.cmd("startinsert")
		end
	end
end, { desc = "Search and Enter Insert Mode" })


