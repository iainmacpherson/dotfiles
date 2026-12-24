-- Snippets available in any file
return {
    require("luasnip").snippet(
        { trig = "date_today" },
        { f(function() return os.date("%B %d, %Y") end) }
    ),
}

