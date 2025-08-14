require "nvchad.mappings"

local map = vim.keymap.set
local nomap = vim.keymap.del

-- LSP
map("n", "]d", vim.diagnostic.goto_next, { silent = true })
map("n", "[d", vim.diagnostic.goto_prev, { silent = true })
map("n", "<leader>d", vim.diagnostic.open_float, { silent = true })

-- tmux-navigator
map("n", "<C-h>", function()
  require("nvim-tmux-navigation").NvimTmuxNavigateLeft()
end)
map("n", "<C-j>", function()
  require("nvim-tmux-navigation").NvimTmuxNavigateDown()
end)
map("n", "<C-k>", function()
  require("nvim-tmux-navigation").NvimTmuxNavigateUp()
end)
map("n", "<C-l>", function()
  require("nvim-tmux-navigation").NvimTmuxNavigateRight()
end)

-- nvim-tree
map("n", "<leader>e", ":NvimTreeToggle<CR>", { silent = true })

-- move lines or blocks
map("v", "J", ":m '>+1<CR>gv=gv")
map("v", "K", ":m '<-2<CR>gv=gv")

-- buffers
map("n", "<leader>bce", function()
  require("nvchad.tabufline").closeAllBufs(false)
end)
map("n", "<leader>bcl", function()
  require("nvchad.tabufline").closeBufs_at_direction "left"
end)
map("n", "<leader>bcr", function()
  require("nvchad.tabufline").closeBufs_at_direction "right"
end)
map("n", "<leader>bf", ":Telescope telescope-tabs list_tabs<CR>")

-- window management
map("n", "<leader>sv", "<C-w>v") -- split window vertically
map("n", "<leader>sh", "<C-w>s") -- split window horizontally
map("n", "<leader>se", "<C-w>=") -- make split windows equal width & height
map("n", "<leader>sx", ":close<CR>") -- close current split window

-- neotest
map("n", "<leader>tr", ":Neotest run<CR>")
map("n", "<leader>ts", ":Neotest stop<CR>")
map("n", "<leader>tm", ":Neotest summary<CR>")
map("n", "<leader>to", ":Neotest output<CR>")
map("n", "<leader>tp", ":Neotest output-panel<CR>")
map("n", "<leader>td", function()
  require("neotest").run.run { strategy = "dap" }
end)

-- toggles
map({ "n", "t" }, "<C-t>v", function()
  require("nvchad.term").toggle { pos = "vsp", id = "vtoggleTerm" }
end, { desc = "terminal toggleable vertical term" })

map({ "n", "t" }, "<C-t>", function()
  require("nvchad.term").toggle { pos = "sp", id = "htoggleTerm" }
end, { desc = "terminal toggleable horizontal term" })

map({ "n", "t" }, "<C-g>", function()
  require("nvchad.term").toggle {
    pos = "float",
    id = "lgit",
    cmd = "lazygit",
    float_opts = {
      relative = "win",
      width = 1,
      height = 1,
    },
  }
end, { desc = "Toggle Lazygit" })

map({ "n", "t" }, "q", function()
  require("nvchad.term").toggle { id = "lgit", cmd = "close" }
end, { desc = "Close Lazygit" })

-- misc
map("n", "<leader>cp", function()
  local path = vim.fn.expand "%"
  vim.fn.setreg("+", path)
  print("Copied: " .. path)
end, { desc = "Copy relative path" })

map("n", "d", '"_d') -- avoid copy when delete
map("n", "x", '"_x') -- avoid copy when cut
map("x", "<leader>p", '"_dP') -- preserve clipboard copy while highlighting another word
