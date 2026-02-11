vim.g.mapleader = " " -- Set leader to Space (or your desired key)
vim.g.maplocalleader = " " -- Set local leader

-- Load plugins or set keymaps *after* the above lines
require("config.keymaps")
require("config.options")
 
require("config.lazy")


