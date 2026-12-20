local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local rep = require("luasnip.extras").rep
local fmta = require("luasnip.extras.fmt").fmta

local snippets = {
	s({ trig = ";bb", snippetType = "autosnippet", wordTrig = false }, fmta([[\mathbb{<>}]], { i(1) })),
	s({ trig = ";bf", snippetType = "autosnippet", wordTrig = false }, fmta([[\mathbf{<>}]], { i(1) })),
	s({ trig = ";f", snippetType = "autosnippet", wordTrig = false }, fmta([[\dfrac{<>}{<>}]], { i(1), i(2) })),
	s({ trig = ";la", snippetType = "autosnippet", wordTrig = false }, t([[\leftarrow]], { i(1), i(2) })),
	s({ trig = ";ra", snippetType = "autosnippet", wordTrig = false }, t([[\rightarrow]], { i(1), i(2) })),
	s({ trig = ";v", snippetType = "autosnippet", wordTrig = false }, fmta([[\vec{<>}]], { i(1) })),
	s(
		{ trig = ";cv", snippetType = "autosnippet", wordTrig = false },
		fmta([[\begin{bmatrix} <> \end{bmatrix}]], { i(1) })
	),
	s(
		{ trig = "begin" },
		fmta(
			[[
        \begin{<>}
            <>
        \end{<>}
    ]],
			{ i(1), i(0), rep(1) }
		)
	),
	s({ trig = "int" }, fmta([[\int{<>}]], { i(1) })),
	s({ trig = "sqrt" }, fmta([[\sqrt{<>}]], { i(1) })),
	s({ trig = "text" }, fmta([[\text{<>}]], { i(1) })),
	s({ trig = "ceil" }, fmta([[ \lceil <>\rceil ]], { i(1) })),
	s({ trig = "floor" }, fmta([[ \lfloor <>\rfloor ]], { i(1) })),
	s({ trig = "choose" }, fmta([[ {<>\choose <>} ]], { i(1), i(2) })),
	s({ trig = "conjugate" }, fmta([[ \overline{<>} ]], { i(1) })),
	s({ trig = "der" }, fmta([[ \dfrac{d<>}{d<>} ]], { i(1), i(2, "x") })),
	s({ trig = "pder" }, fmta([[ \dfrac{\partial <>}{\partial <>} ]], { i(1), i(2, "x") })),
}

local surround = {
	["("] = ")",
	["{"] = "}",
	["["] = "]",
	["|"] = "|",
}

for open, close in pairs(surround) do
	snippets[#snippets + 1] = s(
		{ trig = ";" .. open, snippetType = "autosnippet", wordTrig = false },
		fmta(string.format("\\left%s<>\\right%s", open, close), { i(1) })
	)
end

local letters = {
	a = "alpha",
	b = "beta",
	d = "delta",
	e = "epsilon",
	g = "gamma",
	h = "eta",
	m = "mu",
	n = "nabla",
	o = "omega",
	p = "pi",
	r = "rho",
	s = "sigma",
	th = "theta",
	ta = "tau",
}

for key, letter in pairs(letters) do
	snippets[#snippets + 1] = s({ trig = "," .. key, snippetType = "autosnippet" }, { t("\\" .. letter) })
	snippets[#snippets + 1] = s(
		{ trig = "," .. string.upper(key), snippetType = "autosnippet" },
		{ t("\\" .. string.upper(string.sub(letter, 0, 1)) .. string.sub(letter, 2)) }
	)
end

return snippets
