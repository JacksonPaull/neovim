
-- Required additional setup for nvim-tree race condition
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("config.lazy") -- Bootstrap lazy
require("config.keymaps") -- Load keymaps and basic vim options
require("config.plugins")  -- Load all plugins
