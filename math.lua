local tex_utils = require("tex_utils")
local in_math = tex_utils.in_mathzone

local function with_limits(trigger, command)
  return s(trigger,
    fmta(command .. [[_{<>}^{<>}]], { i(1), i(2) }),
    { condition = in_math }
  )
end

return {
  -- mathzone
  s({ trig = "mk", dscr = "Inline Math", snippetType = "autosnippet" },
    fmta([[\(<>\)]], { i(1) }),
    { condition = tex_utils.in_text }
  ),
  s({ trig = "dm", dscr = "Display Math", snippetType = "autosnippet" },
    fmta([[
      \[
      <>
      \]
    ]], { i(1) }),
    { condition = tex_utils.in_text }
  ),

  -- math

  s({ trig = "inn", snippetType = "autosnippet" },
    { t([[\in]]) },
    { condition = in_math }
  ),

  s({ trig = "**", snippetType = "autosnippet" },
    { t([[\cdot]]) },
    { condition = in_math }
  ),
  s({ trig = "xx", snippetType = "autosnippet" },
    { t([[\times]]) },
    { condition = in_math }
  ),
  s({ trig = "//", snippetType = "autosnippet" },
    fmta(
      [[\frac{<>}{<>}]],
      { i(1), i(2) }
    ),
    { condition = in_math }
  ),

  s({ trig = "sq", dscr = "sqrt" },
    fmta([[\sqrt{<>}]], { i(1) }),
    { condition = in_math }
  ),
  s({ trig = "sqo", dscr = "sqrt" },
    fmta([[\sqrt[<>]{<>}]], { i(1, [[3]]), i(2) }),
    { condition = in_math }
  ),

  s({ trig = "sr", wordTrig = false },
    { t([[^{2}]]) },
    { condition = in_math }
  ),
  s({ trig = "cb", wordTrig = false },
    { t([[^{3}]]) },
    { condition = in_math }
  ),

  s({ trig = "td", wordTrig = false },
    fmta([[^{<>}]], { i(1) }),
    { condition = in_math }
  ),
  s({ trig = "^^", wordTrig = false, snippetType = "autosnippet" },
    fmta([[^{<>}]], { i(1) }),
    { condition = in_math }
  ),
  s({ trig = "sd", wordTrig = false },
    fmta([[_{<>}]], { i(1) }),
    { condition = in_math }
  ),
  s({ trig = "__", wordTrig = false, snippetType = "autosnippet" },
    fmta([[_{<>}]], { i(1) }),
    { condition = in_math }
  ),

  s({ trig = "ovl" },
    fmta([[\overline{<>}]], { i(1) }),
    { condition = in_math }
  ),
  s({ trig = "hat" },
    fmta([[\hat{<>}]], { i(1) }),
    { condition = in_math }
  ),

  s({ trig = "(%d+)o", regTrig = true, wordTrig = false, snippetType = "autosnippet" },
    fmta([[<>^{\circ}]], { l(l.CAPTURE1) }),
    { condition = in_math }
  ),

  with_limits("dint", [[\int]]),
  with_limits("dsum", [[\sum]]),
  with_limits("dprod", [[\prod]]),
  with_limits("dand", [[\bigwedge]]),
  with_limits("dor", [[\bigvee]]),
  with_limits("dcup", [[\bigcup]]),
  with_limits("dcap", [[\bigcap]]),

  s({ trig = "opname", snippetType = "autosnippet" },
    fmta([[\operatorname{<>}]], { i(1) }),
    { condition = in_math }
  ),

  -- arrows
  s({ trig = "->", snippetType = "autosnippet" },
    { t([[\to]]) },
    { condition = in_math }
  ),
  s({ trig = "!>", snippetType = "autosnippet" },
    { t([[\mapsto]]) },
    { condition = in_math }
  ),
  s({ trig = "c>", snippetType = "autosnippet" },
    { t([[\hookrightarrow]]) },
    { condition = in_math }
  ),
  s({ trig = "ar", snippetType = "autosnippet" },
    fmta([=[\arrow[<>]]=], { i(1) }),
    { condition = function() return tex_utils.in_env("tikzcd") end }
  ),

  -- amsmath matrices
  s({ trig = "([pbBvV])mat", regTrig = true },
    fmta(
      [[\begin{<kind>matrix} <> \end{<kind>matrix}]],
      {
        kind = l(l.CAPTURE1),
        i(1),
      }
    ),
    { condition = in_math }
  ),

  -- Sets
  s({ trig = "OO", snippetType = "autosnippet" },
    { t([[\emptyset]]) },
    { condition = in_math }
  ),
  s({ trig = "NN", snippetType = "autosnippet" },
    { t([[\mathbb{N}]]) },
    { condition = in_math }
  ),
  s({ trig = "ZZ", snippetType = "autosnippet" },
    { t([[\mathbb{Z}]]) },
    { condition = in_math }
  ),
  s({ trig = "QQ", snippetType = "autosnippet" },
    { t([[\mathbb{Q}]]) },
    { condition = in_math }
  ),
  s({ trig = "RR", snippetType = "autosnippet" },
    { t([[\mathbb{R}]]) },
    { condition = in_math }
  ),
  s({ trig = "CC", snippetType = "autosnippet" },
    { t([[\mathbb{C}]]) },
    { condition = in_math }
  ),
  s({ trig = "SS", snippetType = "autosnippet" },
    { t([[\mathbb{S}]]) },
    { condition = in_math }
  ),
}
