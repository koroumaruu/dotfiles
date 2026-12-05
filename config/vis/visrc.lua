require('vis')
-- theme
vis.events.subscribe(vis.events.INIT, function()
	vis:command("set theme base16themes/base16-caelus")
end)

-- actual config
vis.events.subscribe(vis.events.WIN_OPEN, function(win)
    vis:command("set tabwidth 4")
    vis:command("set numbers true") 
    vis:command("set autoindent true")
    vis:command("set showspaces false")
    vis:command("set showtabs false")
    vis:command('set relativenumber')
    vis:command("set expandtab on")
    vis:command("set autoindent on")
    vis:command("set shell /usr/bin/env bash")
    vis:map(vis.modes.NORMAL, " fm", function()
    	vis:command("open .")
    	vis:feedkeys("<C-w>k")
    	vis:command("wq!")
    end, "")
end)

	-- plugins --
-- modal
local modal = require('plugins/vis-modal')
-- vis-autoclose
local autoclose = require('plugins/vis-autoclose')
-- lsp
local lsp = require('plugins/vis-lspc')
lsp.ls_map.clangd = {
	formatting_options = {
		tabSize = 4,
		bin = 'clangd',
		InsertSpaces = false,
	}
}
lsp.ls_map.lua = {
	name = 'lua-language-server',
	cmd = 'lua-language-server',
	settings = {
		Lua = {
			diagnostics = {gloals = {'vis'} },
			},
	}
}

-- commentary (comment blocks "<Leader>gc")
local commentary = require('plugins/vis-commentary')()
