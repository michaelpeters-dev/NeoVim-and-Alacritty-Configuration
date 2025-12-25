-- File search
vim.keymap.set('n', '<leader>p', ':GFiles<CR>', { desc = 'Search git files' })
vim.keymap.set('n', '<leader>P', ':Files<CR>', { desc = 'Search all files' })

-- Run current file
vim.keymap.set('n', '<leader>r', function()
  vim.cmd('w')

  local filetype = vim.bo.filetype
  local filename = vim.fn.expand('%:t')
  local filepath = vim.fn.expand('%:p')
  local filenamestem = vim.fn.expand('%:t:r')
  local filedir = vim.fn.expand('%:p:h')

  if filetype == 'python' then
    vim.cmd('belowright split | terminal python3 "' .. filepath .. '"')

  elseif filetype == 'java' then
    vim.cmd('belowright split | terminal cd "' .. filedir ..
      '" && javac "' .. filename ..
      '" && java "' .. filenamestem .. '"')

  elseif filetype == 'cpp' then
    vim.cmd('belowright split | terminal cd "' .. filedir ..
      '" && g++ -std=c++17 "' .. filename ..
      '" -o "' .. filenamestem ..
      '" && "./' .. filenamestem .. '"')

  elseif filetype == 'c' then
    vim.cmd('belowright split | terminal cd "' .. filedir ..
      '" && gcc "' .. filename ..
      '" -o "' .. filenamestem ..
      '" && "./' .. filenamestem .. '"')

  elseif filetype == 'javascript' then
    vim.cmd('belowright split | terminal node "' .. filepath .. '"')

  else
    print("No run command configured for filetype: " .. filetype)
  end
end, { noremap = true, silent = true })

