local lexers = vis.lexers

local colors = {
	['base00'] = '#0f0f0f', -- Default Background
	['base01'] = '#1c1e1b', -- Lighter Background (status bars, line numbers)
	['base02'] = '#242623', -- Subtle UI / Active Status
	['base03'] = '#595c55', -- Comments, Invisibles
	['base04'] = '#7d948a', -- Dark Foreground (inactive status bar)
	['base05'] = '#c8c9b8', -- Default Foreground, Caret, Operators
	['base06'] = '#dfe0cf', -- Light Foreground
	['base07'] = '#dfe0cf', -- Lightest Foreground
	['base08'] = '#b86b52', -- Variables, Tags, Errors (Red)
	['base09'] = '#cc7e64', -- Integers, Booleans, Constants (Bright Red / Orange)
	['base0A'] = '#c2a35a', -- Classes, Types, Search Highlight (Yellow)
	['base0B'] = '#6e8c45', -- Strings (Green)
	['base0C'] = '#769682', -- Regex, Escape Chars, Support (Cyan)
	['base0D'] = '#7d948a', -- Functions, Methods (Bright Blue)
	['base0E'] = '#8f7476', -- Keywords, Storage (Magenta)
	['base0F'] = '#d6b96e', -- Deprecated, Embedded Tags (Bright Yellow)
}

lexers.colors = colors

local fg = ',fore:' .. colors.base05 .. ','
local bg = ',back:' .. colors.base00 .. ','

lexers.STYLE_DEFAULT           = bg .. fg
lexers.STYLE_NOTHING           = bg
lexers.STYLE_CLASS             = 'fore:' .. colors.base0A
lexers.STYLE_COMMENT           = 'fore:' .. colors.base03 .. ',italics'
lexers.STYLE_CONSTANT          = 'fore:' .. colors.base09
lexers.STYLE_DEFINITION        = 'fore:' .. colors.base0E
lexers.STYLE_ERROR             = 'fore:' .. colors.base08 .. ',italics'
lexers.STYLE_FUNCTION          = 'fore:' .. colors.base0D
lexers.STYLE_KEYWORD           = 'fore:' .. colors.base0E
lexers.STYLE_LABEL             = 'fore:' .. colors.base0A
lexers.STYLE_NUMBER            = 'fore:' .. colors.base09
lexers.STYLE_OPERATOR          = 'fore:' .. colors.base05
lexers.STYLE_REGEX             = 'fore:' .. colors.base0C
lexers.STYLE_STRING            = 'fore:' .. colors.base0B
lexers.STYLE_PREPROCESSOR      = 'fore:' .. colors.base0A
lexers.STYLE_TAG               = 'fore:' .. colors.base08
lexers.STYLE_TYPE              = 'fore:' .. colors.base0A
lexers.STYLE_VARIABLE          = 'fore:' .. colors.base08
lexers.STYLE_WHITESPACE        = 'fore:' .. colors.base02
lexers.STYLE_EMBEDDED          = 'fore:' .. colors.base0F
lexers.STYLE_IDENTIFIER        = fg

lexers.STYLE_LINENUMBER        = 'fore:' .. colors.base03 .. ',back:' .. colors.base00
lexers.STYLE_LINENUMBER_CURSOR = 'fore:' .. colors.base0A .. ',back:' .. colors.base01
lexers.STYLE_CURSOR            = 'fore:' .. colors.base00 .. ',back:' .. colors.base05
lexers.STYLE_CURSOR_PRIMARY    = 'fore:' .. colors.base00 .. ',back:' .. colors.base06
lexers.STYLE_CURSOR_LINE       = 'back:' .. colors.base01
lexers.STYLE_COLOR_COLUMN      = 'back:' .. colors.base01
lexers.STYLE_SELECTION         = 'fore:#1c1e1b,back:#b8bc98'
lexers.STYLE_STATUS            = 'fore:' .. colors.base04 .. ',back:' .. colors.base01
lexers.STYLE_STATUS_FOCUSED    = 'fore:' .. colors.base06 .. ',back:' .. colors.base02
lexers.STYLE_SEPARATOR         = lexers.STYLE_DEFAULT
lexers.STYLE_INFO              = 'fore:default,back:default,bold'
lexers.STYLE_EOF               = 'fore:' .. colors.base03
