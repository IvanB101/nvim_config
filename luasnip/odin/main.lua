local ls = require("luasnip")
local s = ls.snippet
local fmta = require("luasnip.extras.fmt").fmta

local snippets = {
	s(
		{ trig = "test", desc = "print value in vim clipboard" },
		fmta(
			[[
        @(test)
        <> :: proc(t: ^testing.T) {
            <>
        }
        ]],
			{ i(1), i(0) }
		)
	),
	s(
		{
			trig = "disable_format",
		},
		fmta(
			[[
        // odinfmt: disable
        <>
        // odinfmt: enable
    ]],
			{i(0)}
		)
	),
    -- TODO: default 'contructor' for type
}

return snippets
