-- Fits with tmux prefix being on C-a
vim.keymap.set('n', '<C-s>', '<C-a>')

-- Remap alternate-file to '', easier on my stupid keyboard
vim.keymap.set({ 'n', 'v', 'o' }, "<leader>'", '<C-^>')

-- Use <Tab> to cycle through buffers in tab
vim.keymap.set('n', '<Tab>', '<C-W>w')
vim.keymap.set('n', '<S-Tab>', '<C-W>W')

-- Split buffer
vim.keymap.set('n', '<leader>v', ':vsp<CR>')
vim.keymap.set('n', '<leader>x', ':sp<CR>')

-- Clear highlighted search easier
vim.keymap.set('n', "<BS>", ':nohlsearch<CR>')

-- Insert one character at end of line, because I am lazy, lol
-- vim.keymap.set("n", "<CR>", function()
--   vim.cmd('normal A' .. vim.fn.nr2char(vim.fn.getchar()) .. '<Esc>')
-- end)

-- Colorcolumn
vim.keymap.set('n', '<leader>c8', function()
  if vim.opt.colorcolumn['_value'] == '80' then
    vim.opt.colorcolumn = ''
  else
    vim.opt.colorcolumn = '80'
  end
end)

vim.keymap.set('n', '<leader>cc', ":execute 'set colorcolumn=' . col('.')<CR>")

-- Find & Replace
-- Stolen from Reddit - replace word under cursor
-- vim.keymap.set('n', '<BS>', 'ciw')
vim.keymap.set('n', '<CR>', 'ciw')

-- Replace all instances of word in file or selection
vim.keymap.set('n', '<leader>a', ":%s,\\<<C-r>=expand(\"<cword>\")<CR>\\>,")
vim.keymap.set('v', '<leader>a', ":s,\\<<C-r>=expand(\"<cword>\")<CR>\\>,")

-- Stop * jumping to next occurrence
vim.keymap.set('n', '*', ':keepjumps normal! mi*`i<CR>')

-- Find and replace
-- TODO(mark 2026-12-17): Integrate GrugFar
vim.keymap.set("n", "<leader>s", ":%s,")
vim.keymap.set("n", "<leader>S", ":s,")
vim.keymap.set("v", "<leader>S", ":s,")

-- Take visual selection and search with it
vim.keymap.set('v', "//", [=[y/\V<C-R>=escape(@",'/\')<CR><CR>]=])

-- Yank
-- These keys are awkward to reach in combination on my stupid keyboard
vim.keymap.set("n", '+', '"+')
vim.keymap.set("v", '+', '"+')

-- open current file in vscode with the working directory open as a folder
vim.keymap.set('n', '<leader>oo', function()
  vim.fn.jobstart({ 'code', vim.fn.expand('%'), '--add', '.', '-r' })
end)

-- Spellchecking
vim.keymap.set('n', '<leader>c', ':setlocal spell!<CR>')
vim.keymap.set('n', 'zG', 'zg')
vim.keymap.set('n', 'zg', '1z=')
