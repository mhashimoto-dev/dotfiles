-- core setting
vim.opt.langmenu = 'en_US.UTF-8'
vim.cmd('language message en_US.UTF-8')
vim.opt.clipboard = 'unnamedplus'
vim.g.mapleader = " "

-- common keymaps
vim.keymap.set("i", "jk", "<ESC>", { silent = true })
vim.keymap.set("n", "<S-h>", "^", { silent = true })
vim.keymap.set("n", "<S-l>", "$", { silent = true })
vim.keymap.set("v", "<S-h>", "^", { silent = true })
vim.keymap.set("v", "<S-l>", "$", { silent = true })
vim.keymap.set("n", "+", "<C-a>", { silent = true })
vim.keymap.set("n", "-", "<C-x>", { silent = true })
vim.keymap.set("n", "j", "gj", { silent = true })
vim.keymap.set("n", "k", "gk", { silent = true })
vim.keymap.set("n", "gj", "j", { silent = true })
vim.keymap.set("n", "gk", "k", { silent = true })
vim.keymap.set("n", "gh", "%", { silent = true })
vim.keymap.set("v", "gh", "%", { silent = true })

-- vscode only
if vim.g.vscode then
  vim.keymap.set("n", "gd", function() vim.cmd("call VSCodeNotify('editor.action.revealDefinition')") end, {silent = true })
  vim.keymap.set("n", "gr", function() vim.cmd("call VSCodeNotify('editor.action.goToReferences')") end, { silent = true })
  vim.keymap.set("n", "gi", function() vim.cmd("call VSCodeNotify('editor.action.goToImplementation')") end, { silent = true })
  vim.keymap.set("n", "<leader>r", function() vim.cmd("call VSCodeNotify('editor.action.rename')") end, { silent = true })
  vim.keymap.set("n", "<leader>s", function() vim.cmd("call VSCodeNotify('workbench.action.gotoSymbol')") end, { silent = true })
end

-- neovim only
if not vim.g.vscode then
  vim.cmd [[syntax enable]]
  vim.wo.number = true
end