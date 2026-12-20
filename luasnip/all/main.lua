local ls = require("luasnip")
local s = ls.snippet
local fmt = require("luasnip.extras.fmt").fmt
local sn = ls.snippet_node
local d = ls.dynamic_node

local snippets = {}

local special_comments = {
	"error",
	"fix",
	"hack",
	"info",
	"note",
	"perf",
	"check",
	"todo",
	"warn",
}

for _, tag in ipairs(special_comments) do
	snippets[#snippets + 1] = s(
		{ trig = tag },
		d(1, function(_, parent)
			local env = parent.snippet.env
			return sn(nil, fmt(env.LINE_COMMENT .. " " .. tag:upper() .. ": {}", i(0)))
		end, {})
	)
end

return snippets
